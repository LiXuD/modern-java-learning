# 2.2 JAVA_HOME 与版本切换

## 1. 元数据与目标
P0，60–90分钟，8/21/25。理解环境变量、路径查找、进程继承、jenv作用域、Maven启动JVM；独立切换并恢复。本节无新增JEP/API。依据2.1用户实测：macOS ARM64、zsh、jenv0.5.5；全局zulu64-1.8.0.442，temurin64-21.0.13.1、temurin64-25.0.5.1已验证；JAVA_HOME当时未设置；Maven3.9.15曾运行Homebrew OpenJDK25.0.2，另有手动Maven3.6.3。安装后Maven当前状态须重查。IDE/Maven编译toolchain留2.3/2.4。

## 2. 背景与旧方案
JAVA_HOME是外部工具遵循的环境变量惯例，开发环境指完整JDK根目录（含bin/java和bin/javac），不是bin目录或Java8内嵌jre。java.home是运行时系统属性，8常指JDK下jre，现代JDK通常为运行时根目录。PATH是Shell查找命令的目录序列；函数、别名、内建与缓存也可能影响解析。JAVA_HOME本身不决定直接执行java时的PATH选择。export让变量传给后续子进程，不能修改父进程、已启动的IDE/JVM或所有终端。
传统固定方案：export JAVA_HOME=/path/to/jdk8；export PATH="$JAVA_HOME/bin:$PATH"。适合固定部署；在多版本机器反复覆盖会造成路径累积/错配。可在子Shell内受控设置并退出自动恢复，不在jenv管理的全局配置中硬编码。zsh登录Shell读取.zprofile，交互Shell读取.zshrc，.zshenv适用范围更广；ZDOTDIR可改变位置。已有jenv正确加载，不盲目追加初始化，不修改系统/usr/bin/java。

## 3. 现代管理与优先级
jenv不负责下载JDK；2.1已用add注册。PATH优先shims，由jenv解析真实工具。绝对路径绕过shim。global写用户级JENV_ROOT/version（不是系统全局）；local在当前目录写.java-version，子目录继承，最近祖先优先；shell设置当前会话JENV_VERSION，shell --unset清除；单命令JENV_VERSION=版本 java -version覆盖会话选择且不持久。
0.5.5源码：非空JENV_VERSION优先；否则按JENV_DIR/PWD查找当前/祖先.java-version，兼容同目录.jenv-version；再回退JENV_ROOT/version及旧global/default；未配置或显式system走系统选择。无效已指定版本会报错，不静默回退。local --unset会移除当前目录两个版本文件，仅在自己创建的实验目录使用。global读取jenv global；本节不改全局8。
版本别名不是实际JDK数，同主版本多个供应商优先使用实际验证的完整名称。补丁升级后完整别名可能变化，应有更新流程；团队共享.java-version须约定每人有对应别名，否则报未安装。CI用明确JDK安装及实际工具验证，不依赖开发者本机别名。

## 4. 原理：export插件和Maven
已直接读取jenv 0.5.5标签源码（见references）。jenv init - 会将shims放PATH前并清除JAVA_HOME/JDK_HOME；export插件设置JAVA_HOME为jenv javahome指向的注册路径，若含javac亦设置JDK_HOME。zsh版本将函数加入precmd_functions并首次执行；主要在每次显示交互提示符前刷新。因此同一条复合命令cd && mvn、jenv shell后立即运行Maven或单命令JENV_VERSION覆盖时，不能假定继承的JAVA_HOME已刷新。将切换与检查拆开输入，脚本显式设置JAVA_HOME并验证，必要时在子Shell将对应JDK/bin放在PATH前（不在父Shell永久修改）。
Maven官方安装要求JDK和JAVA_HOME或PATH。Homebrew formula当前源码使用可覆盖JAVA_HOME的包装器，缺省使用其声明的OpenJDK；具体用户3.9.15已安装包装器及mavenrc尚未检查。不得从当前formula依赖推定本机版本。先只读核查实际mvn路径、包装器JAVA_HOME和exec行，再以JAVA_HOME="$(jenv prefix 完整别名)" /opt/homebrew/bin/mvn -version做受控对照。若仍不一致，检查mavenrc/包装器/别名等，不擅自卸载依赖；Maven3.9+最低8运行要求不等于所有插件兼容25或8。
Maven JVM、项目编译器、--release目标、IDE项目SDK与部署JVM是不同层次，2.4/2.5详解；mvn -v只证明Maven自身运行时，不证明生成的Class版本。非交互脚本和GUI可能不加载.zshrc/precmd，不能依赖交互钩子。JDK8 java.home可落在jre而JAVA_HOME应完整JDK根目录。
## 5. 实际场景与长期方案
默认全局Zulu8，学习25，历史21，临时目录验证local、子目录继承、shell覆盖及恢复、单命令覆盖；之后经用户决定是否将真实学习项目设local25。先检查git status、已有.java-version/.jenv-version，不覆盖未提交文件；不由助手创建根配置或修改真实项目。共享文件需团队同意，私有设置可选择本地排除规则（不擅自改.gitignore）。固定别名的代价是更新需维护。企业CI明确安装及验证JDK、Maven版本和toolchain；不要随意修改全局配置、启用插件或升级软件。现有8可能补丁旧，仅用于实验，不据此批准生产。
## 6. 误区与恢复
echo JAVA_HOME不证明实际java；which/command -v可能仅显示shim，jenv which java/javac与版本输出更可靠。jenv global不能覆盖local/shell，jenv shell --unset只清会话选择；不在真实项目运行local --unset而删除已有配置。启用export会影响新终端中依赖JAVA_HOME的工具，先基线对照；若要恢复此前无插件状态，jenv disable-plugin export，关闭测试终端、新开终端验证（旧Shell钩子可能残留）；不要自动修改启动文件。若启用后无JAVA_HOME，先看jenv doctor、插件目录、jenv javahome、precmd_functions和初始化顺序，不反复追加配置。系统GUI不自动继承终端环境。本节所有新操作待用户执行。

## 7. 本机包装器实测补充（2026-12-16）
A实验已确认本机Maven3.9.15包装器第2行使用 `JAVA_HOME="${JAVA_HOME:-/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home}"` 前置赋值，exec实际mvn脚本，传递带引号的$@；当前JAVA_HOME未设置，mvn -version显示Homebrew25.0.2，而jenv的java/javac为Zulu8。:-不检查路径合法性，非空传入值优先；B显式覆盖运行时仍需实测，下游mavenrc未核查。详见[验收记录](assessment.md)。

## 8. Maven显式JAVA_HOME实测（2026-12-16）
B通过：同一Maven3.9.15在显式Zulu1.8.0_442与Temurin25.0.5.1下均启动成功，命令结束后JAVA_HOME仍未设置、全局Zulu8未改变，默认Maven再次运行Homebrew25.0.2。与A包装器源码一致，验证了前置环境赋值的作用域及默认JDK可覆盖；不推定项目或插件兼容性。见[验收](assessment.md)。

## 9. export本机实测（2026-12-16）
C通过：用户启用export后插件链接、doctor均正常，JAVA_HOME/JDK_HOME及javahome指向Zulu8注册根目录，java/javac和Maven3.9.15实际JVM均为Zulu8。原全局版本保持，Homebrew包装器接受已设置的JAVA_HOME。当前默认环境统一；切换时的precmd刷新及Maven同步仍待D/E验证，不能推广为所有脚本或GUI均同步。见[验收](assessment.md)。

## 10. local/shell本机实测（2026-12-16）
D通过：临时目录25及子目录继承，shell21覆盖，单命令8后恢复21，shell --unset恢复local25，local --unset恢复global8；已检查阶段JAVA_HOME与Maven3.9.15 JVM一致。单命令覆盖仅实测java，未测同一命令中的JAVA_HOME或Maven；precmd复合命令边界仍为E选做。见[验收](assessment.md)。

## 11. precmd刷新边界实测（2026-12-16）
E通过：同一行jenv shell 25及检查时，jenv/java为Temurin25，JAVA_HOME和Maven仍Zulu8；下一提示符后JAVA_HOME/Maven同步为25；shell --unset后恢复8。与0.5.5 zsh export源码吻合。实际验证的是shell切换形式，并非已运行cd && mvn构建。脚本显式设置目标JAVA_HOME与PATH，验证实际JVM及编译器，不依赖提示符。详见[验收](assessment.md)。
