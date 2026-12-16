# 分步实验：IDEA多SDK（macOS ARM64）

先A并提交结果，再按实际IDE版本进行B–E。不要同时改真实项目、Shell启动文件或全局Importer；若界面不同先记录，勿盲改。保持全局Zulu8、export启用。无须安装新的JDK。默认使用独立原生IntelliJ构建项目与另一个Maven实验项目，不创建课程根POM。

## A. 只读环境盘点（当前任务）
1. IDEA菜单 IntelliJ IDEA > About IntelliJ IDEA（也可搜索About），记录版本、Build #、Runtime version、VM/vendor、aarch64/arm64。不要复制授权账户信息、设备ID或用户名。
2. File > Project Structure（macOS默认常见⌘;，菜单为准）> Platform Settings > SDKs，记录已注册SDK名称、版本、Home path（可脱敏），尤其Zulu8/Temurin21/25。已有项目打开时只读Project SDK、Language level和Modules，Cancel退出；没有项目可暂只做About和终端。
3. 若有已打开Maven项目，可只读Settings/Preferences > Build, Execution, Deployment > Build Tools > Maven（home）、Importing（JDK for importer）、Runner（JRE），不改变任何值，不提交settings.xml或凭据。Tools > Terminal检查Add project JDK to PATH是否存在及状态。
4. 在外部终端执行：
```sh
jenv version
echo "JAVA_HOME=${JAVA_HOME:-未设置}"
for V in zulu64-1.8.0.442 temurin64-21.0.13.1 temurin64-25.0.5.1; do
    echo "=== $V ==="
    JDK=$(jenv prefix "$V") || continue
    (cd -P "$JDK" && pwd -P) || continue
    "$JDK/bin/java" -version
    "$JDK/bin/javac" -version
done
```
5. 若当前有IDE项目，在其新开Terminal中执行 `jenv version; echo "JAVA_HOME=${JAVA_HOME:-未设置}"; type -a java javac mvn; java -version; javac -version; mvn -version`，记录当前项目、终端与外部差异（不公开真实项目名）。无IDE项目则稍后C/E检查。该结果不能证明IDE Runner或Application JRE。

## B. 注册已安装JDK及创建独立工程
选择File > New > Project > Java，Build system=IntelliJ（非Maven/Gradle），位置使用仓库外自建实验目录idea-sdk-lab，JDK选Temurin25，关闭示例代码及Create Git repository选项（如果有）。若25未注册，Add SDK from disk选A所得真实JDK Home；macOS文件选择可用⌘⇧G输入路径。JDK8 Home需有bin/javac，不能选择jre。也可在Project Structure > SDKs通过+ Add JDK注册；三个发行商明确，复用已经指向相同安装的条目，不改已有共享SDK。新增SDK注册是IDE应用级操作，按需增加，不删除旧条目。若IDE不能识别25或没有25正式语言级别，先反馈版本与错误，勿擅自更新。Project SDK25，Project language level=25正式非preview。默认Boot Runtime不改。

## C. 原生IDE构建：三个模块、目标及运行时
Project Structure > Modules，默认模块可命名modern25，File > New > Module或+创建legacy8和modern21（Java/IntelliJ），均独立无模块依赖，source root为各自src（若未标记，右击Mark Directory as > Sources Root）。配置：
| 模块 | Dependencies Module SDK | Sources Language level | Java Compiler per-module bytecode | Run JRE |
| --- | --- | --- | --- | --- |
| legacy8 | Zulu8 | 8 | 8 | Zulu8 |
| modern21 | Temurin21 | 21 | 21 | Temurin21 |
| modern25 | Project SDK (25) | Project default (25) | 25 | Temurin25 |

Settings > Build, Execution, Deployment > Compiler > Java Compiler：Use compiler Javac，记录Use --release option和Use compiler from module target JDK when possible（若本机有）；保持默认release启用，Project bytecode25，逐模块显式目标8/21/25。仅实验项目设置，不改变全局默认编译器。
将examples/maven-runner/src/main/java/lab/SdkProbe.java原样复制到每个模块src/lab/SdkProbe.java（package lab，同名类在无依赖的不同模块内；若IDE提示歧义，手动创建Application配置并明确模块）。Run > Edit Configurations，创建3个Application配置，Main class=lab.SdkProbe，Use classpath of module选相应模块，JRE显式选对应SDK，保留Build before launch。Build > Rebuild Project（仅实验项目），分别运行。预期运行版本8/21/25、java.class.version52/65/69、class.file.version52.0/65.0/69.0、probe=PASS。JAVA_HOME是继承环境，不是运行时证据。记录实际Run控制台首行启动命令和探针输出。若输出目录不同，在Modules > Paths核对实际路径；可以用Temurin25的javap -v检查三个实际Class文件（-classpath指向模块生产输出根目录，类名lab.SdkProbe），不猜路径。IDEA内部构建可能用较新构建JDK交叉编译，不能从major推断javac。
将legacy8的Run配置复制一份，仍使用legacy8模块classpath，仅将JRE改为Temurin25；不改目标8。运行预期class.file.version52.0、java.class.version69.0，证明运行JRE与SDK/产物不同。保留原配置。若想验证25产物运行8失败，F选做或2.6。
在Project SDK25下打开新IDE Terminal，重复A终端命令，比较Application25与Terminal；记录Add project JDK to PATH状态、实际jenv版本，不要求两者必须不同，不切换应用级设置。若IDE Terminal启用Run Commands using IDE，优先检查实际输出所在窗口以免把Maven工具窗口当Shell。

## D. Maven导入/Runner与项目目标对照
使用仓库中examples/maven-runner独立POM和源码，复制整个目录到仓库外另一个实验目录（保留目录结构，不带.idea、target），File > Open选择pom.xml并Open as Project（新窗口）。首次下载可能需网络；不修改公司settings.xml、镜像、仓库认证或全局Importer。POM只有普通Java8兼容探针，固定maven-compiler-plugin3.13.0与release8，无java.version自定义属性、无业务依赖；不创建根POM。
先检查实际Project/Module SDK和Language Level/Target；POM导入后可能重新配置语言/目标。为实验项目Project SDK选25，若导入重置则记录有效模型，不强行让所有模块等于25。Settings > Build Tools > Maven主页，Maven home path选择现有Homebrew Maven3.9.15真实安装目录（A/B记录 /opt/homebrew/Cellar/maven/3.9.15/libexec，稳定opt链接若存在可用；不是bin/mvn）。或保留Bundled并记录版本差异，不强制更换。Importer JDK只读记录（常见Internal JRE），保留；官方说明该设置可能影响全IDE。Maven Runner JRE明确选择Temurin25。Maven工具窗口执行以下目标（例如Execute Maven Goal，输入目标而非前缀mvn；或建立Maven运行配置，JRE使用Runner默认，确认没有单独覆盖）：
```text
org.apache.maven.plugins:maven-help-plugin:3.5.2:evaluate -Dexpression=java.version -q -DforceStdout
org.apache.maven.plugins:maven-help-plugin:3.5.2:evaluate -Dexpression=java.home -q -DforceStdout
```
两条分别执行。核对Run控制台启动命令中的Java路径、输出版本/路径；可再查java.vendor。help插件系统属性表达式在此最小POM无同名覆盖，首轮下载可能失败，保留错误。以Temurin25 Runner执行clean compile（仅实验项目），查看成功状态，Temurin25 javap检查target/classes的lab.SdkProbe major52、minor0；不要把IDE out目录混作Maven target。再将Runner JRE仅在该实验项目改Zulu8，重复evaluate验证8（保留POM release8不变），可选再次clean compile并检查52。若IDE版Maven集成不支持8 Runner，记录实际报错，使用本机显式JAVA_HOME命令行对照为替代证据；不降低IDE自身JBR。恢复实验项目Runner25。Importer只读记录，非必须修改，理解其职责；不要用Runner结果声称Importer JVM已独立验证。
Maven工具窗口Runner设置与IDEA Terminal中的mvn不同。若启用Delegate IDE build/run actions to Maven，记录并区分原生构建与委托构建，本节C必须原生IntelliJ项目；D以Maven工具窗口目标为准。

## E. 验收及恢复
对照Boot Runtime、Project SDK、Module SDK、Language Level、Target、Application JRE、Importer、Runner、Terminal。确认三个模块及8产物25运行的实测；Maven Runner两次实际JVM及固定8目标产物；外部终端jenv global仍8且export保留。关闭实验项目可保留已新增的可用SDK，不删除或改名既有条目；无真实项目更改。若某个配置与版本差异有关，记录实际错误和安全替代，不将未做项标为已完成。

## F. 选做
1. 将25模块产物在真实Zulu8运行（IDE可提前拒绝，命令行直接运行才证明JVM异常），随后恢复；2.6系统讲解。
2. 在临时8模块尝试record声明（此前已学16正式），观察语言级别拒绝，删除测试片段再Rebuild。语言级别与API检查不等价。
3. 若新版IDE Terminal有Add project JDK to PATH且需要改变，先记录原值（可能应用级），仅在用户同意时测试并恢复，新建会话观察zsh/jenv覆盖；默认只读。
4. 2.2 EnvironmentProbe及第一章独立实验按原计划；不将本节Probe替代所有旧实验。

助手源代码冒烟：Linux amd64 Debian OpenJDK21.0.12.1，javac --release 8（obsolete警告）及默认21分别成功，运行probe=PASS、class.file.version52.0/65.0，与javap一致；运行时65.0。Maven、IDEA、macOS及真实8/25未在助手环境执行。用户A–E待实测。
