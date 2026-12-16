# 2.2 实践验收记录

2026-12-14 已讲授并归档。2.1核心范围通过，思考题29/30；全局Zulu8、Temurin21/25实测已完成，JAVA_HOME与Maven不一致是既有记录，安装后当前状态待复核。本节仅指导用户执行，不修改本机或项目版本文件。A/B/C/D核心实验与E选做实际输出已提交并验收，首次理论评分32/40，补充验收8/10；理论与核心完整验收通过。
- [x] A 本机当前基线及Maven包装器检查（2026-12-16用户实测）
- [x] B Maven显式JAVA_HOME两版本对照（2026-12-16用户实测通过）
- [x] C export插件启用/新终端验证（2026-12-16用户实测通过；插件保留，回退方案已讲授）
- [x] D local/子目录继承/shell/单命令优先级、恢复及JAVA_HOME、Maven实测（2026-12-16通过）
- [x] 四道思考题首次评审（32/40）
- [x] 关键概念补充验收（8/10）与基础理论验收
- [x] 完整验收（核心必做范围；F/G不阻塞）
- [x] E precmd刷新边界选做（2026-12-16用户实测）
- [ ] F Java环境属性选做（不阻塞核心验收）
- [ ] G 真实项目local25配置（需用户决定，不默认写入根.java-version）
第一章理论6/6、完整0/6；第二章理论与完整2/7；11/17/27延期及Docker23.5继续保留。下一步2.3 IDEA多SDK。

## A 本机基线验收（2026-12-16）
用户真实输出确认jenv 0.5.5，全局和当前均zulu64-1.8.0.442；JENV_VERSION、JAVA_HOME、JDK_HOME未设置；java/javac经shims，jenv which与javahome指向Zulu8注册目录，java 1.8.0_442-b06、javac 1.8.0_442；插件目录无输出。mvn首先命中/opt/homebrew/bin/mvn，另有手动Maven3.6.3；实际Maven3.9.15，JVM为Homebrew OpenJDK25.0.2，aarch64。个人路径省略。

本机包装器第2行（非个人路径）：
```sh
JAVA_HOME="${JAVA_HOME:-/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home}" exec "/opt/homebrew/Cellar/maven/3.9.15/libexec/bin/mvn"  "$@"
```
参数扩展:-在未设或空时采用默认路径，非空则保留值，不验证路径；前置环境赋值传入exec替换后的Maven启动脚本，$@保留参数边界。这与本机默认Maven JVM实测相符，已确认包装器默认选择机制；下游mavenrc等未单独检查。下一步B：显式指定Zulu8和Temurin25分别运行mvn -version，验证实际覆盖和父Shell不变。用户尚未提交B输出，不提前标记通过，不启用export或修改任何本机配置。无新增联网核验；理论/完整验收仍1/7，第一章及延期安排不变。

## B Maven显式JAVA_HOME对照验收（2026-12-16）
用户按上一轮指令执行单命令JAVA_HOME赋值及原环境检查；Maven均为3.9.15，macOS15.8.1/aarch64，UTF-8。实际结果（个人绝对路径省略）：

| 场景 | Maven JVM | vendor | runtime结构 |
| --- | --- | --- | --- |
| 显式Zulu8 | 1.8.0_442 | Azul Systems, Inc. | Contents/Home/jre |
| 显式Temurin25 | 25.0.5.1 | Eclipse Adoptium | Contents/Home |
| 对照结束后默认 | 25.0.2 | Homebrew | Homebrew OpenJDK Contents/Home |

命令结束后JAVA_HOME未设置，jenv version仍全局zulu64-1.8.0.442，java -version仍Zulu8。实际覆盖与A包装器源码一致：非空传入JAVA_HOME优先，未设置时采用默认Homebrew JDK；前置环境赋值只传入该命令及后续子进程，不持久改变父Shell。无需为此重新安装Maven或卸载Homebrew OpenJDK。仅运行-version，不等同项目编译、测试、插件兼容或toolchain验证。未启用export，C/D及理论验收待执行。下一步由用户在测试终端执行jenv enable-plugin export，关闭该终端后新开正常交互终端，检查插件目录、doctor、jenv version、JAVA_HOME/JDK_HOME、javahome、java/javac及mvn版本；若JAVA_HOME为空或路径不一致，保留输出，不盲改启动文件。插件持久注册，影响新加载jenv的会话；恢复时仅撤本次启用的export并新开终端。无本机远程操作或新增联网核验。

## C export插件配置验收（2026-12-16）
用户实际输出确认export符号链接指向 `/opt/homebrew/Cellar/jenv/0.5.5_2/libexec/available-plugins/export`；doctor三项OK（JAVA_HOME probably set by jenv PROMPT、PATH中Java经shims、jenv正确加载），当前仍为全局zulu64-1.8.0.442。JAVA_HOME、JDK_HOME和jenv javahome均指向该版本注册根目录（省略个人路径）；直接调用JAVA_HOME/bin/java及java -version均为Zulu1.8.0_442-b06、javac为1.8.0_442；Maven仍为3.9.15，实际JVM已切换至Azul 1.8.0_442，runtime为JDK内嵌jre，ARM64。与A/B包装器和0.5.5 export钩子源码解释相符，默认终端/Maven运行环境已统一，未更改全局JDK选择。启用插件为持久用户配置；没有证据表明修改了Shell启动文件，助手未操作本机。回退方案为disable-plugin export后重新打开终端，未实际撤销且无需撤销已正常工作的插件。当前仅验证默认环境，目录和会话切换、同一复合命令刷新边界、实际项目配置、项目构建及理论验收未完成。下一步D在新建临时目录内分条执行切换命令，等待提示符再检查JAVA_HOME与Maven；不修改真实项目或全局配置。无新增联网核验；个人路径不归档。

## D 目录级与会话级切换验收（2026-12-16）
用户在新建临时目录执行，路径脱敏。Maven均为3.9.15。实际结果：

| 阶段 | java | JAVA_HOME | Maven JVM |
| --- | --- | --- | --- |
| local25 | Temurin25.0.5.1 | Temurin25注册根目录 | Temurin25 |
| child继承父目录 | Temurin25 | Temurin25 | 未单独检查 |
| shell21 | Temurin21.0.13.1 | Temurin21注册根目录 | Temurin21 |
| 单次JENV_VERSION=8 | Zulu1.8.0_442 | 未检查 | 未检查 |
| 单次命令结束 | Temurin21 | 未单独检查 | 未检查 |
| shell --unset | Temurin25 | Temurin25 | Temurin25 |
| local --unset | Zulu8 | Zulu8 | Zulu8 |

local阶段.java-version记录temurin64-25.0.5.1，子目录jenv version显示父目录文件；shell阶段JENV_VERSION=temurin64-21.0.13.1，JAVA_HOME/JDK_HOME同步，javac21；单次覆盖8后恢复21；shell --unset后JENV_VERSION未设置、local25生效；确认回到自建临时目录后local --unset，jenv global/version均Zulu8，java/javac/Maven恢复8。验证优先级与恢复、独立交互命令的同步效果。未验证同一复合命令刷新边界或实际项目构建，也未收到返回原始目录的输出，不将其记为已执行。全局8保持，export保留；不记录个人/临时目录绝对路径，不修改真实项目。下一步E选做对照：在已恢复8的实验目录中，单行jenv shell 25与检查，随后下一提示符检查，再shell --unset恢复；另可用显式JAVA_HOME对照。若当前目录不在实验目录，请先确认无其他配置。E/F仍为选做，不新增强制验收项，四道思考题待评。无新增联网核验。

## E precmd刷新边界验收（2026-12-16）
用户在课程目录内实际运行同一行 `jenv shell temurin64-25.0.5.1; jenv version; echo "JAVA_HOME=$JAVA_HOME"; java -version; mvn -version`，结果如下（个人路径省略）：

| 阶段 | jenv选择 | java | JAVA_HOME | Maven 3.9.15 JVM |
| --- | --- | --- | --- | --- |
| 同一行切换与检查 | Temurin25（JENV_VERSION） | 25.0.5.1 | Zulu8注册根目录 | Azul 1.8.0_442 |
| 下一次提示符后检查 | Temurin25 | 25.0.5.1 | Temurin25注册根目录 | Eclipse Adoptium 25.0.5.1 |
| shell --unset后下一提示符检查 | 全局Zulu8 | 1.8.0_442 | Zulu8注册根目录 | Azul 1.8.0_442 |

实测与已核验的jenv0.5.5 zsh export钩子源码相符：JENV_VERSION立即改变shim选择，JAVA_HOME在precmd刷新前仍保留旧值，Homebrew Maven使用继承的JAVA_HOME。该实验验证同一行shell切换，不声称已实测cd && mvn的另一种形式或所有非交互环境。脚本应显式设置经核验的JAVA_HOME及对应PATH，核查实际java/javac和Maven JVM，构建工具链另行验证；不依赖precmd。全局8已恢复，插件保留。未运行项目构建，未测试F或实际项目配置G，未修改真实项目版本文件。下一步提交此前四道理论题（每题10分，共40分）；不重复已通过实验。无新增联网核验，不归档个人路径。

## 理论题首次评审（2026-12-16）

| 题号 | 用户回答摘要 | 评分 | 评语 |
| --- | --- | ---: | --- |
| 1 | 启用export则使用jenv选中的Zulu8；未启用时java可能8、绝对路径可能25；Maven版本不变 | 5/10 | 题设已明确执行时JAVA_HOME为25、jenv选择8，在本机PATH和Maven包装器条件不变且无提示符刷新时，java为8、绝对路径java为25、Maven启动JVM为25；Maven软件3.9.15不变不等于JVM不变。启用export也不能推翻题设，precmd刷新前可不一致。 |
| 2 | shell21，shell --unset后25，local --unset后8 | 10/10 | 正确，取消覆盖后重新按优先级选择。 |
| 3 | export在下一提示符前刷新；显式绝对路径指定JDK，获取版本成功后构建 | 8/10 | 原理正确；须显式设置供Maven继承的JAVA_HOME，必要时同步PATH，检查实际版本/供应商符合要求及退出状态，失败时停止构建。单独执行指定java不控制Maven。 |
| 4 | 各项目目录jenv local指定版本 | 9/10 | 正确；子目录继承，shell覆盖local，团队共享.java-version需约定注册别名与补丁维护。 |

合计32/40（80%），首次形成性评分保留。核心实践A/B/C/D及E全部通过；由于Q1涉及本节P0核心概念，安排一道文字补充题（10分，单独记录，不覆盖首次成绩），无需重复实验。补充题：假设同一命令行内已执行jenv shell temurin64-25.0.5.1，尚未执行precmd，JAVA_HOME仍指Zulu8，PATH仍优先jenv shims，Homebrew Maven包装器与本机已验证一致。分别判断java -version、"$JAVA_HOME/bin/java" -version、mvn -version中的Java version各是什么，以及如何在不等待提示符且不永久修改父Shell环境的情况下让这一次Maven使用Temurin25。说明Maven软件版本是否改变。答案依据本节A/B/E真实输出和已归档jenv0.5.5源码；本轮无新增实验或联网核验。F选做不阻塞，G真实项目配置未执行。保留全局8/export与原先延期事项。

## 补充理论验收及结课（2026-12-16）

| 子问 | 用户回答 | 得分 | 评语 |
| --- | --- | ---: | --- |
| 1 | Temurin25 | 2/2 | 正确，shim动态解析JENV_VERSION |
| 2 | Zulu8 | 2/2 | 正确，尚未刷新JAVA_HOME，绝对路径调用旧JDK |
| 3 | Maven3.9.15，JVM Zulu8 | 2/2 | 正确，软件版本和运行JVM独立 |
| 4 | `JAVA_HOME="$(jenv prefix zulu64-1.8.0.442)" /opt/homebrew/bin/mvn -version` | 2/4 | 单命令赋值结构正确，但目标别名错误，仍使用Zulu8；不能记为满分 |

正确命令：
```sh
JAVA_HOME="$(jenv prefix temurin64-25.0.5.1)" /opt/homebrew/bin/mvn -version
```
前置赋值仅传给该次Maven命令及其子进程，不依赖precmd、不持久改变父Shell。补充8/10（前三问各2分、末问4分），首次32/40保留，单独记录，不将两成绩合并为新的正式分数。结合B用户已实际正确指定Temurin25并确认Maven JVM及父Shell恢复，A–D核心实验和E选做均已通过，认定本节理论及核心范围完整验收通过；保留第四问错误及纠正，不推定笔误、不重复实验或增加必做验收。F EnvironmentProbe未运行；G实际项目local25未实施，是否配置须用户决定；IDE/Maven Toolchains及构建兼容性后续验证。全局Zulu8、export保留；本轮无新增本机操作或联网核验。第一章完整0/6、11/17/27和Docker23.5延期不变；下一节2.3 IDEA 多 SDK 配置。
