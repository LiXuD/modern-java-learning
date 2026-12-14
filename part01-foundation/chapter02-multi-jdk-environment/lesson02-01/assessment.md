# 2.1 实践验收记录

2026-12-14：已讲授并归档完整分步指南；当前仅安排本机盘点第一步，等待用户提交实际输出。前章理论6/6、完整0/6；Docker延至23.5继续保留。用户曾提供Apple Silicon macOS、zsh、Homebrew及IDE/Maven已有安装的环境信息；实际JDK列表、架构、路径、版本尚未核实。个人绝对路径不归档。

- [x] 本机盘点并确认实际JDK与工具链（用户输出已核对）
- [x] 核对原生架构并选定8基线（已有原生Zulu8）
- [x] jenv状态核查（健康检查通过）
- [x] Temurin21/25安装（用户java_home及系统目录证据）
- [x] 8/21/25工具链可用并记录完整版本、发行商、架构（用户实际版本查询）
- [x] JEP493目录对照及Temurin25本地jlink生成/启动验证
- [x] 新Temurin21/25注册jenv（完整别名及原全局选择已核对）
- [x] 临时选择新JDK并核对实际路径、版本（用户实测通过）
- [x] 11/17/27按需验证或记录延期理由（具体延期安排见最终验收）
- [x] JdkProbe真实8/21/25编译运行、Class版本验证及8→25跨版本运行
- [x] 基础环境选择边界（安装与命令选择已实测；IDE/Maven详细配置留2.3/2.4）
- [x] 三道实验思考题通过（29/30）
- [x] 实践练习与理论综合验收
- [x] 完整验收（本节核心必做范围，11/17/27按需延期）
- [ ] 第一章实验逐项补做（见chapter01-backlog.md）

助手Linux21 release8 Probe实测通过，用户实验未完成；没有改动用户本地环境。盘点、jenv健康检查、Temurin21/25安装及工具验证已通过；jenv注册成功；用户Probe编译运行、Class验证及临时选择均通过；本节核心验收完成，其他版本延期已记录。2.2再配置切换方式。

## 实验 A：用户本机盘点（2026-12-14）

依据用户提交的真实终端输出，第一阶段盘点通过。仅保存技术摘要，省略用户名、个人绝对路径、无关应用及设备标识。

- macOS 15.8.1，arm64，zsh，原生Homebrew（/opt/homebrew）。
- java_home -V识别5套用户级JDK；系统级目录没有列出条目。Maven运行时另确认一套Homebrew OpenJDK。发现6套Java运行环境，不代表6套编译工具均验证。
- java/javac经jenv shims，当前Zulu8，javac 1.8.0_442；JAVA_HOME未设置。macOS java_home默认Oracle25。Homebrew Maven 3.9.15实际运行于Homebrew OpenJDK25.0.2；PATH另有Maven3.6.3。jenv注册表/选择来源/插件及Maven包装脚本尚未检查，不断言具体原因。
- Homebrew已安装formula maven和openjdk；保留Homebrew依赖，不卸载、不升级所有软件。

| 主版本 | 发行版/构建 | 实际版本 | 架构 | 状态 |
| --- | --- | --- | --- | --- |
| 8 | Azul Zulu 8.84.0.15 | 1.8.0_442-b06 | arm64 | 当前java/javac实测；基线保留，后续评估安全补丁 |
| 17 | Oracle OpenJDK | 17.0.2 | arm64 | 已发现，未执行验证，补丁旧 |
| 18 | Oracle OpenJDK | 18.0.1.1 | arm64 | 已发现，非课程必需 |
| 21 | Oracle GraalVM | 21.0.7+8.1 | arm64 | 已发现，保留，课程另装Temurin21 |
| 25 | Oracle JDK | 25.0.2 | arm64 | 已发现，java_home默认，课程另装Temurin25 |
| 25 | Homebrew OpenJDK | 25.0.2 | aarch64 | Maven运行实测，javac未单独验证 |
| 11/27 | 未发现 | — | — | 按需补齐 |

下一阶段：先检查 jenv version、versions、doctor、plugins（jenv无独立plugins命令时用jenv commands及本地启用插件目录）与which java/javac。用brew info --cask temurin@21/25确认后逐一安装两个原生ARM64 JDK，不改jenv global/local/shell设置，不启用插件或改zsh配置。安装后java_home -V并用确切新JDK Home的java/javac验证，避免同版本过滤选中Oracle/GraalVM。11/17/27按需补齐；现有17/18保留。已发现8/21/25不等于课程目标工具链均已验证。后续2.2处理jenv选择与JAVA_HOME同步，2.4区分Maven自身运行JDK和编译工具链。当前只验收盘点和8基线选择，尚未完成Probe、安装、其余实验或理论验收。参考[jenv官方文档](https://github.com/jenv/jenv)、[Homebrew temurin@21](https://formulae.brew.sh/cask/temurin@21)、[temurin@25](https://formulae.brew.sh/cask/temurin@25)，2026-12-14核对。未在用户机器执行任何命令。

## 实验 A 补充：jenv 健康检查（2026-12-14）
用户实际输出：jenv 0.5.5；全局配置选中 zulu64-1.8.0.442；注册列表包括 system、8/17/18/21/25 的版本及发行商别名；doctor 三项 OK（无 JAVA_HOME、PATH 命令为 shims、正确加载）；which java/javac 均指向所选 Zulu8 的 jenv 版本目录；插件目录无输出。确认全局选择、命令代理正常，未见启用 export 插件，与 JAVA_HOME 未设置一致；具体 Maven 启动机制尚未实测。别名不是独立安装，同主版本新增发行商时可能出现通用别名冲突，注册后检查实际指向，优先选完整且含发行商的名称。官方参考 [jenv README](https://github.com/jenv/jenv)、[temurin@21](https://formulae.brew.sh/cask/temurin@21)、[temurin@25](https://formulae.brew.sh/cask/temurin@25)，2026-12-14重新检索。暂不启用 export、不改 global/local/shell；后续2.2受控配置，Maven实际JVM及toolchain留2.4核验。下一步用户检查brew info后安装两个cask，再提交java_home -V和系统级JDK目录列表，按实际新JDK路径验证并注册。安装结果尚未提交；本机Probe及完整验收仍待完成。仅保留技术摘要，不记录个人绝对路径。

## 实验 B：Temurin 21/25 安装确认（2026-12-14）
用户java_home -V由5增至7套注册JDK，另外保留此前发现的Homebrew OpenJDK。新增系统级Temurin21.0.13.1、25.0.5.1，均arm64，供应商Eclipse Adoptium，目录分别为 /Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home 与 temurin-25.jdk/Contents/Home；java_home默认选新25。jenv注册列表仍无新版本，全局Zulu8及java -version不变。仅确认安装与发现，尚未执行新java/javac、jlink、Probe、jenv add；不记录个人路径。
用户报告21下载约200MB、25约137MB，约减少31.5%，与Adoptium官方JEP493打包变化一致，但未独立核验具体下载包大小/摘要。JDK24交付JEP493，发行商可在构建时启用；Temurin24起启用、25默认无jmods，仍是完整JDK并能从当前运行时镜像链接。本机对照jmods、lib/modules及jlink --verbose待执行。详见theory/experiments/references。OpenJDK JEP原页本次不可访问，依据Adoptium官方公告及Oracle GraalVM24 release notes交叉核对。

## 实验 C：Temurin 工具链与 JEP493 本机实测（2026-12-14）

依据用户实际 macOS ARM64 终端输出，两个目标JDK的java、javac、jlink版本查询均成功，file确认Mach-O 64-bit executable arm64。

| 项目 | Temurin21 | Temurin25 |
| --- | --- | --- |
| 完整运行时构建 | 21.0.13.1+2-LTS | 25.0.5.1+2-LTS |
| javac及jlink版本查询 | 21.0.13.1 | 25.0.5.1 |
| JMOD目录 | 79M | 不存在 |
| lib/modules | 134M | 138M |
| JDK Home安装占用 | 335M | 294M |

du -sh为近似磁盘占用，25较21少41M，约12.24%；其他文件差额估算122M/156M，不能将79M JMOD减少全部计为净节省，也不能由跨版本总量严格隔离JEP493的贡献。此前报告的下载约200MB/137MB仍为用户近似值，未核验实际下载包字节数或摘要。

用户以Temurin25的jlink执行 --add-modules java.base --output <临时目录>/runtime25 --verbose，输出“基于当前运行时映像进行链接”和“java.base jrt:/java.base （运行时映像）”，随后新运行时bin/java -version成功，显示25.0.5.1+2-LTS。这验证了本机JEP493从当前运行时镜像链接的能力；不意味着所有发行商都省略JMOD，未测试跨平台链接、21实际链接、完整业务兼容或安全性。21仅验证jlink版本查询。1.1实验3获得部分证据，模块列表、Hello运行和定制镜像体积仍需补做。

8/21/25核心工具链的身份、架构、java/javac已确认；JdkProbe编译、执行及javap仍待完成。下一步将两个新JDK准确路径注册到jenv并核对实际别名和路径，保留全局Zulu8，不启用export或改变global/local/shell。11/17/27仍待按需安装或明确延期。无新增联网核验或助手代替用户实验。

## 实验 D：jenv 注册确认（2026-12-14）
用户实际输出确认 jenv versions 新增 21.0.13.1、25.0.5.1、temurin64-21.0.13.1、temurin64-25.0.5.1；原oracle64-21.0.7、oracle64-25.0.2及通用别名仍存在。jenv version 仍为全局zulu64-1.8.0.442；java -version 显示Zulu ARM64 1.8.0_442-b06，javac 1.8.0_442。注册成功，不推断21.0/25.0通用别名实际指向；完整新别名路径尚待核对。下一步使用单命令JENV_VERSION临时选择，不修改全局/本地/shell设置、不启用export，分别执行jenv which java/javac、java/javac -version。再使用确切Zulu8/Temurin21/25工具路径和独立临时输出目录完成JdkProbe默认编译（52/65/69）、跨版本运行及javap检查。11/17/27尚待按需安装或记录延期。未执行用户机器命令、未新增联网核验或实测；个人绝对路径不归档。

## 实验思考题评审（2026-12-14）
用户提交三道题的文字答案，尚未提交此前安排的临时选择与JdkProbe实际终端输出。形成性评分每题10分（不是新增选择题），合计29/30，通过，不据此确认代码实验执行。

| 题目 | 用户回答摘要 | 得分 | 评审 |
| --- | --- | ---: | --- |
| 同源码三编译器Class版本 | 不同版本编译器遵循相应JVMS，JVMS规定Class版本编号 | 9/10 | 默认编译目标下判断正确；还取决于显式编译目标，例如支持的--release，25可生成目标21的65.0、目标17的61.0。JVMS规定格式及版本，不要求现代javac仅产生当前最高版本。 |
| JDK25运行8产物与javap | java.class.version来自25运行时，javap读实际Class结构，切换运行时不改变原文件 | 10/10 | 正确。69.0是运行时支持的Class格式版本属性，52.0是原文件major/minor；旧javap不保证解析较新格式，统一25工具检查。 |
| 绝对路径javac与jenv | 不会改变全局默认版本 | 10/10 | 正确，直接调用指定工具绕过shim，不修改全局版本文件、PATH或JAVA_HOME。 |

纠偏依据沿用本节已核验的[JVMS25 §4.1](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.1)、[javac25](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javac.html)、[javap25](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javap.html)。本轮未新增联网核验、未实际执行用户电脑命令。下一步提交上一轮临时选择、三套真实JDK默认编译运行及javap、8产物在25运行的输出；11/17/27按需安装或明确延期，并完成剩余验收。保留历史JEP493本机实测与第一章实验待补状态。

## 实验 E：JdkProbe 多版本编译、运行及字节码验证（2026-12-14）

依据用户真实终端输出，macOS ARM64，以三套JDK的绝对路径分别调用javac和java，独立输出目录8/21/25；三次编译后运行均成功（&&连接，probe=PASS），随后使用Temurin25的javap -v核验。

| 项目 | Zulu8 | Temurin21 | Temurin25 |
| --- | --- | --- | --- |
| java.version | 1.8.0_442 | 21.0.13.1 | 25.0.5.1 |
| java.runtime.version | 1.8.0_442-b06 | 21.0.13.1+2-LTS | 25.0.5.1+2-LTS |
| java.vendor | Azul Systems, Inc. | Eclipse Adoptium | Eclipse Adoptium |
| java.specification.version | 1.8 | 21 | 25 |
| java.class.version | 52.0 | 65.0 | 69.0 |
| java.vm.name | OpenJDK 64-Bit Server VM | OpenJDK 64-Bit Server VM | OpenJDK 64-Bit Server VM |
| os.name / os.arch | Mac OS X / aarch64 | Mac OS X / aarch64 | Mac OS X / aarch64 |
| java.home结构（脱敏） | Contents/Home/jre | Contents/Home | Contents/Home |
| 默认编译产物major/minor | 52/0 | 65/0 | 69/0 |
| 运行 | probe=PASS | probe=PASS | probe=PASS |

跨版本实验：使用Temurin25运行8编译输出目录中的JdkProbe，probe=PASS，java.version=25.0.5.1，java.runtime.version=25.0.5.1+2-LTS，java.vendor=Eclipse Adoptium，java.class.version=69.0；再次用25的javap检查同一输出目录，major52、minor0不变。验证本例普通旧Class可由现代JVM执行、运行时属性与实际Class头的区别，以及JDK8内嵌JRE与现代运行时根目录差异。未做文件哈希比对、反向运行失败、--release实测、第三方库或业务兼容/性能测试，后续2.5/2.6补充；不从本例推定全部应用兼容。与实验思考题29/30一致。

本次完成JdkProbe三版本默认编译/运行、字节码与8→25跨版本实验。第1.1环境识别和Class版本、第1.2发行商识别、第1.6身份识别可复用部分证据，原独立程序、同主版本跨发行版、许可证核验等仍按原计划执行，不将第一章任一小节完整验收标为通过。

剩余：用户未提交JENV_VERSION单命令临时选择、jenv which java/javac与恢复默认的输出；11/17/27按需安装或明确延期（建议11/27暂缓，保留已有17作历史对照，实际版本执行验证待做）；环境选择、IDE和Maven边界按课程后续深入。本轮不新增思考题、不更改用户环境、不保存个人路径或编译产物。终端提示仓库工作区非干净（具体原因未知），同步前使用git status --short确认，不使用reset/clean或强制覆盖。无新增联网核验，未代替用户执行本机命令。

## 实验 F：jenv 临时版本选择及最终验收（2026-12-14）

用户实际执行单命令JENV_VERSION选择两套Temurin，jenv which java/javac均指向对应版本的jenv注册目录（个人路径省略），实际执行版本一致。命令结束后jenv version仍显示由全局配置选中的Zulu8，默认java/javac均1.8.0_442。

| 选择 | java完整运行时版本 | javac版本 | 结果 |
| --- | --- | --- | --- |
| temurin64-21.0.13.1 | 21.0.13.1+2-LTS | 21.0.13.1 | 通过 |
| temurin64-25.0.5.1 | 25.0.5.1+2-LTS | 25.0.5.1 | 通过 |
| 全局zulu64-1.8.0.442（临时命令结束后） | 1.8.0_442-b06 | 1.8.0_442 | 原选择不变 |

结论：核心8/21/25环境安装、注册、身份、原生架构、绝对路径及临时选择验证、三版本默认编译运行、Class检查、8→25运行、JEP493本机链接实验均通过；实验思考题29/30。不新增思考题。安装与命令选择的区别已由本机实测证明；项目SDK、JAVA_HOME/export与Maven自身JVM和编译工具链的具体配置/验证转入2.2–2.4，不声称已经完成这些后续操作。

按本节原定8/21/25核心优先、11/17/27按需补齐的验收范围，教学安排为：11暂缓安装，首次真实11对照实验前补齐；17保留已发现的Oracle OpenJDK17.0.2，未执行验证，不视为当前安全基线，按需安装并核验更新的Temurin17；27暂缓至前沿特性实验前安装官方适用版本。该安排为教师依据课程优先级作出的延期决定，并非用户明确确认已安装或验证全部六版本；后续可调整，延期项不遗失。现有18及其他发行版保留。

第2.1节按核心必做实验和按需延期记录的既定范围，理论及实践综合验收通过，完整验收1/7（第二章，按本节范围；不表示六版本全部安装）。第一章完整验收仍0/6，原有实验补做清单及Docker23.5延期继续保留；尚未执行release、反向兼容性、IDE/Maven配置等后续实验。用户真实终端输出为验收依据，本轮无新增联网核验或助手本机实测，不修改用户电脑配置，不记录个人绝对路径。下一节2.2 JAVA_HOME 与版本切换。
