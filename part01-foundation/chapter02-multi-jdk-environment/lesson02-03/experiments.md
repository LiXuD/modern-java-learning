# 分步实验：IDEA多SDK（macOS ARM64）

先A并提交结果，再按实际IDE版本进行B–E。不要同时改真实项目、Shell启动文件或全局Importer；若界面不同先记录，勿盲改。保持全局Zulu8、export启用。无须安装新的JDK。默认使用独立原生IntelliJ构建项目与另一个Maven实验项目，不创建课程根POM。

## A. 只读环境盘点

<a id="idea-check"></a>
### A2 · 在本机核对界面，约 3 分钟

[A1 命令行和已保存配置](assessment.md#mac-baseline)已有实测。本轮只做下方第 1、2 项。若停在欢迎页，点 New Project → Java，展开 JDK 列表，只观察已登记和自动发现的候选，随后 Cancel。无需打开工作项目。若已有项目，优先查看 SDKs 页，可点 + 看探测结果，不选中新增项。看见多个 21 时，找发行商和补丁号。若界面只显示简短名称，如实记录，留到 B 按 Home 核实。

记录格式：`Build / Runtime / 已登记 SDK / 仅探测到的 Temurin / 是否已有项目`。只回传文字，隐藏账号、路径、项目名。先想一想：About 中出现 25，能证明课程项目已经选择 Temurin 25 吗？若无项目，将第 3、5 项留到隔离项目，已有第 4 项证据无需重复。

### 完整复查步骤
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

<a id="idea-lab"></a>
## B. 注册已安装JDK及创建独立工程

根据 [A2 的候选列表](assessment.md#idea-observed)，按以下顺序操作。若还停留在已有项目的设置页，先 Cancel，避免把 Project SDK 的变更落到原工程。

1. **新建实验工程**。从欢迎页 New Project 或 File > New > Project 进入 Java 向导。工程名 `idea-sdk-lab`，位置选在课程仓库和业务项目之外。Build system 选 IntelliJ，取消 Git 和示例代码。展开 JDK，选择 **Eclipse Temurin 25.0.5 · aarch64**，核对目录尾部为 `temurin-25.jdk` 再创建。若提示打开方式，选新窗口。
2. **补齐 SDK**。在实验工程打开 File > Project Structure > Platform Settings > SDKs。确认 Temurin 25 已登记。点击 +，选择 **Eclipse Temurin 21.0.13 · aarch64**，核对 `temurin-21.jdk`。若已登记同一安装则复用。保留 `zulu-1.8`，不重复添加 jenv 的 Zulu 候选。SDK 登记可供多个项目使用，不修改已有条目的名称或路径。
3. **核对项目默认值**。Project Settings > Project 中选 Temurin 25，Language level 选 25 正式版，或确认 SDK default 解析为 25 正式版。Apply 后 OK，重新打开复核。记录两套 Temurin 的 SDK 名称、目录末段、Project SDK 和 Language level，模块留给 C。

**找不到候选时**　选择 Add JDK from Disk，按 ⌘⇧G 输入下方真实 Home。若无法识别 25 或没有 25 正式语言级别，记录版本和错误，先不要升级或改 Boot Runtime。

```text
/Library/Java/JavaVirtualMachines/temurin-25.jdk/Contents/Home
/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home
```

B 的检查点：Project SDK 指向 Temurin 25，Language level 为 25 正式版，SDKs 中三套课程 JDK 均可选。此时尚未验证编译与运行。

## C. 原生IDE构建：三个模块、目标及运行时
<a id="module-setup"></a>
### C1 · 模块 SDK 与语言级别

1. 保留现有 idea-sdk-lab 模块，用它承担 Java 25 实验。其 src 已是源码根，模块继承 Project SDK。无需改名或另建第四个模块。
2. 通过 File > New > Module 或项目结构的模块页 + 新建两个 Java 模块 legacy8、modern21。选 IntelliJ 构建系统，分别放在工程下的同名目录，避免放入任何已有 src。三个模块之间不添加依赖。
3. 打开项目结构 → 模块。逐个查看依赖项（Dependencies）里的模块 SDK，以及源（Sources）里的语言级别。按下表前 3 列设置，确认各自 src 为源码根。若没有 src，在该模块下创建并标记为 Sources Root。Apply 后重新打开核对。
4. 记录模块名、SDK、语言级别。先预测项目 SDK 若改为 21，哪些模块会跟随，哪些会保留原设定。只做推演，不改项目配置。

本轮只做前三列，后两列留到 C2。


| 模块 | Dependencies Module SDK | Sources Language level | Java Compiler per-module bytecode | Run JRE |
| --- | --- | --- | --- | --- |
| legacy8 | Zulu8 | 8 | 8 | Zulu8 |
| modern21 | Temurin21 | 21 | 21 | Temurin21 |
| idea-sdk-lab | Project SDK (25) | Project default (25) | 25 | Temurin25 |

<a id="compile-targets"></a>
### C2 · 编译目标与应用运行验证

<a id="probe-layout"></a>
#### 为什么项目中常见 src/main/java？

Maven 与 Gradle Java 插件默认将生产 Java 源码放在 src/main/java，测试源码放在 src/test/java。它们分别作为源码根。Java 文件里的 package 声明决定所属包。IDEA 在未设置包前缀时按相对源码根的目录推导期望包名。

| 源码根 | 文件相对模块的位置 | IDEA 期望的包名 |
| --- | --- | --- |
| src/main/java | src/main/java/lab/SdkProbe.java | lab |
| src | src/lab/SdkProbe.java | lab |
| src | src/main/java/lab/SdkProbe.java | main.java.lab |

这次实验沿用三个模块现有的 src 根，因此将文件放到 src/lab。也可以保留熟悉的 src/main/java/lab，此时在独立 IDEA 工程中应取消父目录 src 的源码根标记，改标 src/main/java，保留 package lab;。Maven 或 Gradle 工程优先使用构建模型并重新导入。已通过本次产物核验，无需重新移动。

#### 第一步：只验证编译

1. 在实验工程打开设置 → 构建、执行、部署 → 编译器 → Java 编译器。使用 Javac。记录跨版本编译的 --release 和尽可能使用模块目标 JDK 编译器两个选项的原值，保留默认启用的 --release。仅调整当前实验项目。
2. 项目字节码版本设为 25。逐模块设置 legacy8 为 8（部分界面显示 1.8）、modern21 为 21、idea-sdk-lab 为 25。若原模块继承项目目标且界面省略相同值，记录为继承 25。应用后复查。
3. 将同一份 [SdkProbe.java](examples/maven-runner/src/main/java/lab/SdkProbe.java) 分别复制到三个源码根下的 lab/SdkProbe.java。保留 package lab，不引入 Maven POM。三份同名类必须位于各自独立的模块中。
4. 仅对实验工程执行 Build → Rebuild Project。记录构建结果。如失败，保留首条错误和所属模块。成功后在工程根目录运行下列命令，比较各自 Class 头。默认位置没有产物时，先在模块 Paths 检查实际输出目录。

```sh
(
  set -e
  CHECK=$(jenv prefix temurin64-25.0.5.1)
  for module in legacy8 modern21 idea-sdk-lab; do
    echo "=== $module ==="
    "$CHECK/bin/javap" -v -classpath "out/production/$module" lab.SdkProbe | grep -E 'minor version|major version'
  done
)
```

预期依次为 52.0、65.0、69.0。此处 javap 只读取 IDEA 生成的文件，不能据此判断实际 javac 版本。

<a id="legacy8-jdk8"></a>
<a id="app-jre"></a>
#### 第二步：验证运行 JRE

##### C2-2.1：先建立 legacy8 的 Application 基线

范围：只在独立原生 IDEA 实验工程 `idea-sdk-lab` 操作。沿用 `legacy8` 的 SDK、语言级别和字节码目标 8；保留 Project SDK 25。无需改 jenv、JAVA_HOME、IDE 自身运行时或 Maven。

1. 在 macOS 顶部菜单选择 **运行 → 编辑配置…**，在左侧点 **+ → 应用程序（Application）**。名称填 `legacy8 - Zulu 8`。先不要勾选「存储为项目文件」。
2. 在 **构建和运行** 区域，将 **使用模块的类路径** 设为 `legacy8`。界面若写成 `-cp`，也是同一项。三个模块都有同名探针，先选模块，再选主类 `lab.SdkProbe`（源文件位于 `legacy8/src/lab/SdkProbe.java`）。
3. 同一区域将 **JRE** 显式选为现有 **Zulu 8u442**（登记名通常为 `zulu-1.8`，核对版本 `1.8.0_442`），不依赖默认选项。保留默认启动前构建，不加 VM 选项、程序参数或环境变量；不要把 JRE 与下面的 Environment variables 混淆。
4. **应用 → 确定**，在工具栏选择 `legacy8 - Zulu 8`，点运行（三角形），不要从另外一个同名类的编辑器 gutter 临时启动。JRE、主类或模块列的位置因 IDE 构建／语言包而异，按字段含义识别。

早期指南把首项称为 `legacy8-JDK8`，实际验收沿用 `legacy8 - Zulu 8`。保留默认工作目录，它决定相对路径的解析位置。旧的 `main.java.lab.SdkProbe` 临时项不适用于当前源码根。

预期控制台：

```text
java.version=1.8.0_442
java.class.version=52.0
class.file.version=52.0
probe=PASS
```

`java.class.version` 是运行 JVM 的 class 版本，`class.file.version` 是这次实际加载的探针字节码头；`probe=PASS` 仅表示探针执行完毕，不校验是否选对版本。再核对启动命令使用 Zulu 的 `bin/java`；进程应以 0 退出。若实际不符，先保留结果，检查当前配置名、JRE 和模块类路径，不要为迁就输出而改项目 SDK。可回传四行输出或首条错误，私人本机路径可打码。

状态：用户的 IDEA Application [基线输出已验收](assessment.md#app-legacy8-zulu8)。[JetBrains 中文 Application 帮助](https://www.jetbrains.com/zh-cn/help/idea/run-debug-configuration-java-application.html)。

<a id="app-legacy8-temurin25"></a>
##### C2-2.2：复制 legacy8 配置，只改运行 JRE

在 **运行 → 编辑配置…** 中选中 `legacy8 - Zulu 8`，点 **复制配置**（双页图标）。将副本命名为 `legacy8 - Temurin 25`，显式选择 **Temurin 25.0.5.1**。保留模块类路径 `legacy8`、主类 `lab.SdkProbe`、默认启动前构建和模块目标 8；不要改原配置、模块 SDK、项目 SDK 或 jenv。保存后从工具栏选择副本运行。

| 输出 | 预期值 |
| --- | --- |
| java.version | 25.0.5.1 |
| java.class.version | 69.0 |
| class.file.version | 52.0 |
| probe | PASS |

这组对照验证同一个类的目标字节码版本不随运行 JRE 改变。不凭相同的 class 版本声称文件逐字节相同；启动前构建可能重新编译。此组 IDEA [实测已通过](assessment.md#app-legacy8-temurin25-result)。


<a id="app-native-21-25"></a>
##### C2-2.3：验证 modern21 和 idea-sdk-lab 的原生目标

在 **运行 → 编辑配置… → ＋ → 应用程序** 新建两份配置，先选模块类路径，再填同名主类 `lab.SdkProbe`。显式选对应 JRE，保留默认启动前构建，不改项目或模块设置。从顶部下拉框分别运行，不使用源码旁的临时配置。

| 配置名 | 模块类路径 | 运行 JRE | java.version 预期 | java.class.version / class.file.version 预期 |
| --- | --- | --- | --- | --- |
| modern21 - Temurin 21 | modern21 | Temurin 21 | 21.0.13.1 | 65.0 / 65.0 |
| idea-sdk-lab - Temurin 25 | idea-sdk-lab | Temurin 25 | 25.0.5.1 | 69.0 / 69.0 |

两组均应输出 `probe=PASS`。若版本或产物不符，先查配置名、模块类路径和 JRE，不改目标来迎合输出。提交各组 `java.version`、`java.class.version`、`class.file.version`、`probe`，或首条错误。两组 IDEA [实测已通过](assessment.md#app-native-results)。

<a id="c2-compiler-checkpoint"></a>
##### C2 收尾：只读核对编译器选项

在实验工程打开 **设置 → 构建、执行、部署 → 编译器 → Java 编译器**。核对「使用编译器」、交叉编译 `--release` 复选框、「尽可能使用模块目标 JDK 的编译器」复选框，以及项目和各模块目标字节码版本。只记录，不切换、不重编译。该页面说明配置意图，不单独证明前一次构建实际调用的 javac 版本或完整参数。参见 [JetBrains 中文 Java 编译器帮助](https://www.jetbrains.com/zh-cn/help/idea/java-compiler.html)。

##### 运行配置排错与终端对照

若 IDE 提示同名类歧义，手动指定模块。沿用上面的独立配置，核对主类、模块类路径和显式 JRE，不要为同名类反复建临时配置。JAVA_HOME是继承环境，不是运行时证据。记录实际Run控制台首行启动命令和探针输出。若输出目录不同，在Modules > Paths核对实际路径；可以用Temurin25的javap -v检查三个实际Class文件（-classpath指向模块生产输出根目录，类名lab.SdkProbe），不猜路径。IDEA内部构建可能用较新构建JDK交叉编译，不能从major推断javac。
若想验证25产物运行8失败，F选做或2.6。
<a id="c2-idea-terminal"></a>
##### C2 收尾：IDE Terminal 与 Application JVM 对照

在 Project SDK 25 的原生实验工程中保留 `idea-sdk-lab - Temurin 25` 运行配置。新建一个 IDEA **终端**会话，确认位于实验工程，再执行：

```sh
jenv version
printf 'JAVA_HOME=%s\n' "${JAVA_HOME:-未设置}"
command -v java
java -version
command -v javac
javac -version
command -v mvn
mvn -version
```

`mvn -version` 不需要项目 POM；只记录 Maven 版本和它报告的 Java 版本。找不到某命令时记录原提示，不安装或重设环境。在 **设置 → 工具 → 终端** 只读记录「将项目 JDK 添加到 PATH」是否勾选；找不到就记为未见。比较 Terminal 的实际 Java 与 Application 的 Temurin 25，不要求二者不同。Application 不靠 shell 的 `java` 命令选 JVM；终端要结合 PATH、jenv 及命令输出判断。不要修改终端设置、jenv 或 JAVA_HOME。见[本机终端对照结果](assessment.md#c2-terminal-result)。

<a id="d-maven-runner"></a>
## D. Maven导入/Runner与项目目标对照
使用仓库中examples/maven-runner独立POM和源码，复制整个目录到仓库外另一个实验目录（保留目录结构，不带.idea、target），File > Open选择pom.xml并Open as Project（新窗口）。首次下载可能需网络；不修改公司settings.xml、镜像、仓库认证或全局Importer。POM只有普通Java8兼容探针，固定maven-compiler-plugin3.13.0与release8，无java.version自定义属性、无业务依赖；不创建根POM。
先检查实际Project/Module SDK和Language Level/Target；POM导入后可能重新配置语言/目标。为实验项目Project SDK选25，若导入重置则记录有效模型，不强行让所有模块等于25。Settings > Build Tools > Maven主页，Maven home path选择现有Homebrew Maven3.9.15真实安装目录（A/B记录 /opt/homebrew/Cellar/maven/3.9.15/libexec，稳定opt链接若存在可用；不是bin/mvn）。或保留Bundled并记录版本差异，不强制更换。Importer JDK只读记录（常见Internal JRE），保留；官方说明该设置可能影响全IDE。Maven Runner JRE明确选择Temurin25。Maven工具窗口执行以下目标（例如Execute Maven Goal，输入目标而非前缀mvn；或建立Maven运行配置，JRE使用Runner默认，确认没有单独覆盖）：
```text
org.apache.maven.plugins:maven-help-plugin:3.5.2:evaluate -Dexpression=java.version -q -DforceStdout
org.apache.maven.plugins:maven-help-plugin:3.5.2:evaluate -Dexpression=java.home -q -DforceStdout
```
两条分别执行。核对Run控制台启动命令中的Java路径、输出版本/路径；可再查java.vendor。help插件系统属性表达式在此最小POM无同名覆盖，首轮下载可能失败，保留错误。以Temurin25 Runner执行clean compile（仅实验项目），查看成功状态，Temurin25 javap检查target/classes的lab.SdkProbe major52、minor0；不要把IDE out目录混作Maven target。再将Runner JRE仅在该实验项目改Zulu8，重复evaluate验证8（保留POM release8不变），可选再次clean compile并检查52。若IDE版Maven集成不支持8 Runner，记录实际报错，使用本机显式JAVA_HOME命令行对照为替代证据；不降低IDE自身JBR。恢复实验项目Runner25。Importer只读记录，非必须修改，理解其职责；不要用Runner结果声称Importer JVM已独立验证。
Maven工具窗口Runner设置与IDEA Terminal中的mvn不同。若启用Delegate IDE build/run actions to Maven，记录并区分原生构建与委托构建，本节C必须原生IntelliJ项目；D以Maven工具窗口目标为准。

### D 的命令行对照与排错

在**独立示例副本**的 pom.xml 同级目录执行，每个 JDK 使用新副本，避免增量编译复用旧产物。下面以 Zulu 8 为例。另两次将第一行别名替换为 `temurin64-21.0.13.1`、`temurin64-25.0.5.1`。离线模式依赖已有缓存，缺少插件时记录缺项。仅在临时副本执行。

```sh
(
  set -e
  JDK=$(jenv prefix zulu64-1.8.0.442)
  CHECK=$(jenv prefix temurin64-25.0.5.1)
  JAVA_HOME="$JDK" /opt/homebrew/bin/mvn -v
  JAVA_HOME="$JDK" /opt/homebrew/bin/mvn -o -B compile
  "$CHECK/bin/javap" -v -classpath target/classes lab.SdkProbe | grep 'or version'
  "$JDK/bin/java" -cp target/classes lab.SdkProbe
)
```

对照[实际结果及旧版失败](assessment.md#mac-baseline)。即使日志打印 release 8，也要核对生效的 source/target 与产物。若使用旧副本出现目标 21 错误，换用本节修订后的示例，保留个人设置。命令行成功只能作为 D 的对照。

<a id="e-final-check"></a>
## E. 验收及恢复
对照Boot Runtime、Project SDK、Module SDK、Language Level、Target、Application JRE、Importer、Runner、Terminal。确认三个模块及8产物25运行的实测；Maven Runner两次实际JVM及固定8目标产物；外部终端jenv global仍8且export保留。关闭实验项目可保留已新增的可用SDK，不删除或改名既有条目；无真实项目更改。若某个配置与版本差异有关，记录实际错误和安全替代，不将未做项标为已完成。

## F. 选做
1. 将25模块产物在真实Zulu8运行（IDE可提前拒绝，命令行直接运行才证明JVM异常），随后恢复；2.6系统讲解。
2. 在临时8模块尝试record声明（此前已学16正式），观察语言级别拒绝，删除测试片段再Rebuild。语言级别与API检查不等价。
3. 若新版IDE Terminal有Add project JDK to PATH且需要改变，先记录原值（可能应用级），仅在用户同意时测试并恢复，新建会话观察zsh/jenv覆盖；默认只读。
4. 2.2 EnvironmentProbe及第一章独立实验按原计划；不将本节Probe替代所有旧实验。

助手源代码冒烟：Linux amd64 Debian OpenJDK21.0.12.1，javac --release 8（obsolete警告）及默认21分别成功，运行probe=PASS、class.file.version52.0/65.0，与javap一致；运行时65.0。Maven、IDEA、macOS及真实8/25未在助手环境执行。用户A–E待实测。

<a id="api-lab"></a>
## C2 随堂对照：Class 52.0 为什么仍会在 Java 8 上失败

[ApiDemo.java](examples/api-compatibility/ApiDemo.java) 使用 Java 9 正式 API List.of，最低正常运行平台为 Java 9。仅用于独立命令行实验，避免放入三个 SdkProbe 模块。以下从本节目录执行，输出按编译方式隔离。后半段包含预期失败，建议逐条观察。

```sh
J25=$(jenv prefix temurin64-25.0.5.1)
J8=$(jenv prefix zulu64-1.8.0.442)
SRC=examples/api-compatibility/ApiDemo.java
LAB=$(mktemp -d)
mkdir "$LAB/loose" "$LAB/strict" "$LAB/real8" "$LAB/current"
"$J25/bin/javac" -source 8 -target 8 -d "$LAB/loose" "$SRC"
"$J25/bin/javap" -c -v -classpath "$LAB/loose" ApiDemo | grep -E 'or version|List.of'
"$J25/bin/java" -cp "$LAB/loose" ApiDemo
"$J8/bin/java" -cp "$LAB/loose" ApiDemo
"$J25/bin/javac" --release 8 -d "$LAB/strict" "$SRC"
"$J8/bin/javac" -d "$LAB/real8" "$SRC"
"$J25/bin/javac" -d "$LAB/current" "$SRC"
"$J8/bin/java" -cp "$LAB/current" ApiDemo
```

对照[实测及讲评](assessment.md#api-check)。先看 class 版本，再查方法引用，最后核对运行时是否提供这一签名。--release 8 同时限制源码、目标和相应平台 API，不能据此保证第三方库的兼容性。

<a id="strip-lab"></a>
## C2 补充对照：String.strip()

[StripDemo.java](examples/api-compatibility/StripDemo.java) 使用 Java 11 正式 API，正常运行需 Java 11 或更高版本。与 SdkProbe 隔离。从本节目录执行，以下最后三条命令分别预期出现运行错误、缺失方法编译错误和编译选项冲突，请逐条观察。

```sh
J25=$(jenv prefix temurin64-25.0.5.1)
J8=$(jenv prefix zulu64-1.8.0.442)
SRC=examples/api-compatibility/StripDemo.java
LAB=$(mktemp -d)
mkdir "$LAB/loose" "$LAB/strict" "$LAB/mixed"
"$J25/bin/javac" -source 8 -target 8 -d "$LAB/loose" "$SRC"
"$J25/bin/javap" -v -c -classpath "$LAB/loose" StripDemo | grep -E 'or version|String.strip'
"$J25/bin/java" -cp "$LAB/loose" StripDemo
"$J8/bin/java" -cp "$LAB/loose" StripDemo
"$J25/bin/javac" --release 8 -d "$LAB/strict" "$SRC"
"$J25/bin/javac" -source 8 -target 8 --release 8 -d "$LAB/mixed" "$SRC"
```

[本机结果](assessment.md#strip-check)。直接使用 javac 时 --release 与 -source、-target 互斥。Maven 插件的配置项如何转换成实际 javac 参数，取决于插件和运行环境。
