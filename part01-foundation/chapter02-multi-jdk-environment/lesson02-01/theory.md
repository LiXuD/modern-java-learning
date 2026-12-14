# 2.1 多版本 JDK 环境管理

## 1. 目标和范围
P0；建议60–90分钟；8/11/17/21/25/27；2026-12-14。建立可靠的并存工具链、识别实际发行商、完整版本和架构、验证编译运行并保存证据。环境管理不是新增Java语言特性，无独立功能JEP/API条目。前章理论6/6已通过，用户实验0/6完整验收，Docker延期23.5不改变。本节以Apple Silicon macOS、zsh、Homebrew为适用场景；不公开个人机器路径。当前安装列表未提供，不假定已安装任何JDK。

## 2. 旧环境与现代方案
长期Java8项目常只配置一个JDK。多版本实验需让多个JDK并存，避免覆盖旧项目。安装位置、当前shell选中的java/javac、IDEA项目SDK、Maven运行JVM与编译toolchain是不同层次。java.class.version表示运行时支持的Class版本，不表示某个程序的产物版本；javap -v检查实际文件。Java规范与操作系统/包管理器选择机制不同。macOS的/usr/bin/java通常是启动入口，不能把它本身当实际JDK目录。用/usr/libexec/java_home -V发现已注册JDK；/Library/Java/JavaVirtualMachines/<bundle>.jdk/Contents/Home为常见路径，用户级安装和未注册formula可能不在列表。Homebrew cask通常运行官方pkg，formula openjdk是另一种构建和管理方式，不能混称Temurin；IDE也可能自行下载JDK。不要修改/usr/bin/java、不删除原JDK、不全局brew upgrade，不擅自修改shell启动文件。

## 3. 目标版本与选型
| JDK | 用途 | 优先级 | Temurin更新系列参考 | 默认普通Class major |
| --- | --- | --- | --- | ---: |
| 8 | 工作基线 | P0 | 8u514 | 52 |
| 11 | 模块化后LTS与API对照 | P1 | 11.0.33.1 | 55 |
| 17 | 现代LTS对照 | P1 | 17.0.21.1 | 61 |
| 21 | 虚拟线程、历史模板实验 | P0 | 21.0.13.1 | 65 |
| 25 | 主学习环境 | P0 | 25.0.5.1 | 69 |
| 27 | 非LTS前沿隔离 | P2 | 27.0.1.1 | 71 |

参考2026-11-27 Adoptium发布公告及12-14检索；是更新系列快照而非永久钉死版本或逐平台二进制核验。选实际平台最新适用安全更新，记录完整build。JDK8原生ARM64若已有则保留；未有时推荐Zulu8（brew cask zulu@8），该cask有Apple Silicon版本，8.0.514系列；Temurin8 cask为Intel macOS构建，Apple Silicon需Rosetta2。若坚持同发行版，可在用户同意后另行使用Rosetta；不自动安装翻译层。现代11/17/21/25/27选Temurin ARM64。27起Temurin不再提供macOS Intel构建。JDK8与现代发行版不同、或Intel与ARM64混用，性能对照需记录混杂变量，不将差异归因于版本。现有可用JDK不重复安装。

## 4. 操作方法
先盘点：sw_vers、uname -m、echo "$SHELL"、brew --version、brew --prefix、/usr/libexec/java_home -V、ls -1 /Library/Java/JavaVirtualMachines、brew list --cask、brew list --formula（关注openjdk/maven）、echo "$JAVA_HOME"、type -a java javac mvn、java -version、javac -version、mvn -version。先确认arm64及原生Homebrew路径（常见/opt/homebrew，不当硬性保证）。若uname为x86_64，排查Rosetta（例如sysctl -in sysctl.proc_translated，原生环境可能返回0或不支持），不要直接安装。
安装前用brew info --cask查看版本、来源、平台；brew update可刷新元数据，但不升级全部软件。已安装或同版本手动安装者先检查，不重复覆盖。按8/21/25优先安装；缺8且选原生时 brew install --cask zulu@8；缺21/25时分别 brew install --cask temurin@21、brew install --cask temurin@25。再按需temurin@11、temurin@17。27使用发行商官方GA macOS aarch64 JDK PKG；2026-12-14 Homebrew不带版本的temurin cask在Apple Silicon指向27.0.1.1系列，但会随新功能版本变化，不能长期作为固定27命令。仅当brew info确认当前确为27且不存在要保留的同cask安装时可brew install --cask temurin。官方下载安装入口adoptium.net/temurin/releases，选择版本、macOS、aarch64、JDK（非JRE），核对实际包及校验值/签名。安装可能需要系统授权，由用户本人操作。不要使用sudo brew或未经审核的远程脚本。Homebrew cask及PKG可能改变macOS默认选择，因此安装后重新检查现有项目，不保证默认java永远不变。
同一个功能版本有多发行商时，java_home -v 21只按版本选择，不保证某品牌；先用-V检查并显式选真实目录。用 /usr/libexec/java_home -F -v 25 --exec java -version 或实际绝对路径运行；8用1.8。-F防止无匹配时回退到默认；命令失败先检查本机man java_home或使用确切路径。确认java/javac/javap来自同一HOME。用file "$JDK/bin/java"及java -XshowSettings:properties -version核对os.arch（aarch64/arm64为ARM；amd64/x86_64为Intel）。不要用JDK目录名代替实测。
长期管理：以发行商、主版本、补丁/build、架构、来源、校验、安装路径（仅本地保存）、用途、日期记录；同一项目固定工具链，不以系统最高版本作为项目版本。安装后检查当前默认及Maven；下一节再教会话切换和恢复。补丁升级前确认项目回归，避免不可控自动升级；不为了稳定冻结安全补丁。生产Linux x86_64和开发macOS ARM64不能共用本机JDK二进制；Class通常可跨平台但JNI、本地库与应用兼容须验证。不要用Rosetta对照作为生产性能证据。

## 5. 验收
执行分步实验，实际盘点输出、安装路径和版本、每个已选JDK java/javac、Probe编译/运行及Class版本。8/21/25为核心，11/17/27按需安装并记录可用或延期原因；不伪造完成状态。课后练习和答题用实际环境。第一章实验按chapter01-backlog.md逐项补做；同版本跨发行版、容器等按后续学习需求。用户已提交盘点及安装列表，实际工具、注册及Probe待验证。

## JEP 493：Temurin 25 为什么更小（安装实践补充，2026-12-14）
传统21 JDK同时有lib/modules运行时镜像与jmods打包模块，后者供jlink使用。JDK24交付JEP493（非预览的JDK构建/工具增强），发行版可在构建时启用从当前运行时镜像链接；Temurin24 GA起启用，25默认省略jmods，仍有java/javac/jlink等完整开发工具。Adoptium公告估计24发行压缩包约缩小35%、安装占用约缩小15%；并非所有JDK/平台/版本的固定比例。用户报告21约200MB、25约137MB，约减少31.5%，与变化相符；具体文件大小、完整性与本机目录尚未独立验证。不能把没有jmods判为JRE或损坏，也不要把21的jmods复制给25。对于启用该特性的Temurin25，当前平台可直接jlink --add-modules java.base --output <新目录> --verbose；跨平台链接需另取与目标平台及JDK版本匹配的JMODs，不能直接从本机运行时镜像生成异平台运行时。不要混用不同版本模块。链接产物仍需测试和随补丁重建。详见[官方公告](https://adoptium.net/en-GB/news/2025/08/eclipse-temurin-jdk24-JEP493-enabled)、[Temurin25公告](https://adoptium.net/news/2025/09/eclipse-temurin-25-available/)。
