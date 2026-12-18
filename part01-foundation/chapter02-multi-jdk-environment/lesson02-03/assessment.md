# 2.3 验收记录（2026-12-16）
## 开课时的历史记录

2.1与2.2核心完整验收通过：2.1思考29/30；2.2首次32/40、补充8/10；已启用export并确认precmd边界。全局Zulu8、Temurin21/25及Homebrew Maven3.9.15已验证。当前IDEA具体版本、JBR、SDK列表、Importer/Runner配置未确认。课程讲授及归档完成；用户实际验收尚未开始。
- [x] A1 本机安装、最近启动日志、持久化 SDK 清单与外部交互 shell 盘点
- [x] A2 About、已注册及检测到的 SDK 界面核对。项目及终端配置在隔离工程分项验证
- [x] B 注册或复用三套真实JDK，独立IntelliJ构建项目
- [x] C1 三个模块的 SDK、语言级别和源码根
- [x] C2 三个模块的编译目标已保存
- [x] C2 编译后检查三个 Class 头，命令行验证同版本运行及 8 产物在 25 运行
- [x] C2 编译器选项与 IDEA Application 四组运行
- [x] C2 IDE Terminal 与 Application 对照
- [x] D Maven Importer只读辨识、Runner25/8实际对照、Maven产物52（若IDE版本限制则记录证据及合理替代）
- [x] E 恢复、IDE Terminal与独立Shell对照、边界总结
- [x] 四道思考题与理论验收
- [x] 完整验收（F 选做不阻塞）
- [ ] F选做（非阻塞）
助手样例实测：Linux x86_64 Debian OpenJDK21.0.12.1，javac --release 8与默认21分别成功，运行probe=PASS、java.class.version65.0；class.file.version52.0与65.0，javap验证一致，--release8有obsolete警告；JAVA_HOME=null。未运行真实8/25、Maven、IDEA或macOS实验。无用户本机新配置，未记录个人路径；没有调整根POM、.java-version、真实项目或全局Importer。第一章完整0/6，第二章理论/完整2/7；原11/17/27及Docker延期不变。下一步A，收到版本和实际设置后再指导B。

<a id="mac-baseline"></a>
## 2026-12-16 本机实测 · A1

下表来自助手在学习用 Mac 上的只读检查。IDEA 当时未运行，未打开已有工程。最近一次启动日志与当前安装包一致，不能代替学生此次 About 观察。

| 检查项 | 实际证据 | 对下一步的影响 |
| --- | --- | --- |
| 系统与 IDE | macOS 15.8.1 arm64；IntelliJ IDEA 2026.1，IU-261.22158.277 | 使用 2026.1 帮助 |
| IDE 运行时 | 12 月 15 日启动记录与安装包内 JBR 均为 25.0.2+10-b329.72，JetBrains，aarch64，OpenJDK 64-Bit Server VM | 保留 JBR，课程项目另选 Temurin 25 |
| IDEA 已保存 SDK | 2026.1 的 jdk.table.xml 有 zulu-1.8、graalvm-jdk-21、openjdk-17 | 复用 Zulu 8。未见两套 Temurin，界面自动探测列表另查 |
| jenv 0.5.5 | export 已启用，全局 Zulu 8。逐一解析真实 Home，java 与 javac 分别匹配 1.8.0_442、21.0.13.1、25.0.5.1 | 21 和 25 选 Eclipse Adoptium，不按主版本猜发行商 |
| 新建交互式登录 zsh | 提示符出现后 JAVA_HOME 指向 Zulu 8，java 走 shim，javac 8，Homebrew Maven 3.9.15 使用 Azul 8 | 符合 2.2 的刷新时机 |
| 本次非交互命令环境 | JAVA_HOME 为空，java 8，Maven 3.9.15 使用 Homebrew 25.0.2 | 同机不同入口可不同，无法据此判断 IDEA Runner |

### 本机命令行对照（不计入 IDE 操作）

使用本节 SdkProbe，在仓库外分目录编译。各 JDK 默认 javac 编译后用同版本 java 运行，再用 Temurin 25 javap -v 交叉检查。Maven 列使用修订后的示例，每轮新建副本，单次 JAVA_HOME 指定对应 JDK，离线 compile 后运行。

| 运行 JVM | 直接 javac 的 Class | Maven 固定目标的 Class | java.class.version |
| --- | --- | --- | --- |
| Zulu 8 | 52.0 | 52.0 | 52.0 |
| Temurin 21 | 65.0 | 52.0 | 65.0 |
| Temurin 25 | 69.0 | 52.0 | 69.0 |

六次运行均为 probe=PASS。另用 Temurin 25 直接运行 Zulu 8 编译的同一份 Class，仍为 52.0，运行时属性为 69.0，PASS。PASS 表示探针成功读取，版本是否正确需比较数值。

**保留失败证据**　原 POM 在 25 上生成 52.0，在 8 上复现“无效的目标发行版 21”。本机用户设置提供 source/target 21，编译插件实际收到 release=8、source=21、target=21。保持原 POM，仅本次覆盖 source/target 为 8，或仅改用临时空用户设置，两组均生成 52.0 并在 8 上运行通过。修订后的 POM 在原有设置下通过上表三组测试。未写用户设置，未调整 jenv、IDE、真实工程或根构建。

<a id="idea-observed"></a>
## 2026-12-16 用户界面实测 · A2 通过

用户提交的 About 显示 IntelliJ IDEA 2026.1，IU-261.22158.277，JetBrains Runtime 25.0.2+10-b329.72，aarch64，与 A1 一致。已登记的三项为 GraalVM 21.0.7、OpenJDK 17.0.2、Zulu 8u442。另有八条检测候选，其中包括两套课程 Temurin。

| IDEA 候选显示 | 本机复核 | 处理 |
| --- | --- | --- |
| Eclipse Temurin 25.0.5 | temurin-25.jdk 下 java 和 javac 均为 25.0.5.1 | B 用作项目 SDK |
| Eclipse Temurin 21.0.13 | temurin-21.jdk 下 java 和 javac 均为 21.0.13.1 | B 登记，供 C 的 21 模块使用 |
| Homebrew OpenJDK 25.0.2 三项 | java、openjdk、openjdk@25 三条链接经 pwd -P 解析到同一套安装 | 不重复登记 |
| jenv Zulu 8u442 | 真实 Home 与已登记 zulu-1.8 一致 | 复用已有 SDK |

候选名称可省略部分版本号。按发行商、架构和实际 Home 辨认，无需重装。About 只能确认 IDE 自身运行时。当日尚未收到随堂题回答，次日讲评见下文。

<a id="project-verified"></a>
## 2026-12-17 实验 B 通过

用户两张截图显示 idea-sdk-lab 的 Project SDK 为 temurin-25，语言级别 25 正式版。五项已登记 SDK 包含 temurin-21、temurin-25、zulu-1.8。助手只读核对 SDK 表，三套 Home 均有 javac。工程持久化配置为 JDK_25、temurin-25 和项目下的 out。现有一个原生 Java 模块 idea-sdk-lab，src 为源码根，inheritedJdk 表示继承项目 SDK。根目录未见 Maven 或 Gradle 构建文件。

### 随堂题反馈（不计入四道正式题）

1. 用户指出开发需要 JDK，能区分 IDE 与项目。结论应为“仅凭 About 无法确认”。本机捆绑 JBR 的 bin/javac -version 实际为 25.0.2，不能笼统断言只有运行能力。该命令也不能证明使用了 Temurin。需要查 SDK 发行商、Home 和项目或模块选择。实际编译器仍需独立验证。
2. 用户判断外部终端输出 8，符合本机默认状态。前提是 java 走 jenv shim，且没有更高优先级的目录或会话选择。助手在工程目录实测默认 1.8.0_442，单次 JENV_VERSION=temurin64-25.0.5.1 时为 25.0.5.1，下一次恢复 1.8.0_442。全局仍为 Zulu 8。IDE 的 SDK 表可跨项目复用，项目选择不会自动改写外部 shell。

<a id="modules-verified"></a>
## 2026-12-17 实验 C1 通过

用户报告三个模块的 SDK 与语言级别为 25、8、21。助手只读核对工程与模块配置，三项均已保存，各自 src 已登记为源码根，未见模块间依赖。项目 SDK 为 temurin-25，语言级别为 JDK_25 且 default=true。

| 模块 | SDK 来源 | 语言级别来源 | 假设仅将项目 SDK 改成 21，预期 SDK / 语言级别 |
| --- | --- | --- | --- |
| idea-sdk-lab | inheritedJdk，继承项目 | 未单独覆盖，继承项目语言级别 | 21 / 21 |
| legacy8 | 显式 zulu-1.8 | 显式 JDK_1_8 | 8 / 8 |
| modern21 | 显式 temurin-21 | 显式 JDK_21 | 21 / 21 |

### 随堂四问反馈

前三问判断均正确。原模块跟随项目，两项显式选择保持不变。modern21 即使与新项目 SDK 同为 21，也仍然独立指定。第四问正确区分了默认值和手动选择。进一步区分两层默认值：项目的 SDK default 跟随项目 SDK，模块的 Project default 继承项目语言级别。模块单独选择 JDK 不会把 Project default 改成该模块 JDK 的版本。

本次是配置推演，未实际切换 SDK。四问不计入正式理论考核。三个 src 核对时均为空，IDE 编译与运行未验证。

<a id="api-check"></a>
## 2026-12-17 C2 编译目标及 API 兼容性随堂题

只读核查 compiler.xml：项目目标 25，idea-sdk-lab 沿用项目目标，legacy8 和 modern21 分别覆盖为 8、21。未从该文件确认实际编译器、跨编译选项和运行时。三个 src 核对时为空。

| 题 | 用户判断 | 讲评 |
| --- | --- | --- |
| 1 | Java API | 正确。List.of 自 Java 9 提供，静态方法调用的语法在本例中符合 Java 8。 |
| 2 | 不能保证，认为编译时会提示错误 | 结论正确。IDE 检查可能提示，但编译器能看到较新平台 API 时也可能放行。 |
| 3 | 编译不通过 | 需修正。题设的 javac 25 仅限制源码和目标版本，默认可解析到 List.of。 |
| 4 | JVM 无法解析，会报错 | 方向正确。8 能读取 52.0，解析 List.of 这个接口方法引用时找不到匹配方法，抛出 NoSuchMethodError。 |

助手在 macOS ARM64 临时目录用 Temurin 25.0.5.1 与 Zulu 8u442 运行[对照实验](experiments.md#api-lab)。仅 source/target 8 时有四条选项警告，编译成功。javap 验证 52.0 与 invokestatic 指向 List.of。相同产物在 25 输出 [Java, JVM]，在 8 退出码 1，异常位置 ApiDemo.java 第 6 行。改用 --release 8 或直接用 8 的 javac 均在第 6 行编译失败。25 默认编译的 69.0 在 8 上另报 UnsupportedClassVersionError。此为命令行实测，不计入 IDE 实操或正式考核。

<a id="strip-check"></a>
## 2026-12-17 C2 补充题与现有产物

| 题 | 用户回答摘要 | 讲评 |
| --- | --- | --- |
| 1–3 | 编译通过，major 52，JDK 25 运行成功 | 均正确，输出 Java |
| 4 | NoSuchMethodError，认为缺少类 | 异常名正确。JDK 8 有 java.lang.String，解析实例方法 strip() 时找不到匹配签名 |
| 5 | 加入 -- release 8 限制 API | 方向正确。写作 --release 8，直接调用 javac 时须替换原有 -source 8 -target 8 |

[本机命令行实验](experiments.md#strip-lab)确认 Temurin 25.0.5.1 产生 52.0，javap 显示 invokevirtual 引用 String.strip。相同产物在 Zulu 8u442 抛出 NoSuchMethodError（退出码 1）。单用 --release 8 时因找不到 strip() 编译失败（退出码 1），两组参数叠加时因选项互斥被拒绝（退出码 2）。保留首次回答，随堂反馈不计正式成绩。

助手只读核对实验工程，三个模块均以各自 src 为源码根。下表为 out/production 现有文件的 javap 结果和命令行运行记录，不据此认定 IDEA Application 已验收。

| 模块 | 实际类名 | Class 头 | 命令行执行 |
| --- | --- | --- | --- |
| legacy8 | main.java.lab.SdkProbe | 52.0 | Zulu 8 与 Temurin 25 均 PASS，运行时属性分别为 52.0、69.0 |
| modern21 | lab.SdkProbe | 65.0 | Temurin 21 PASS，运行时属性 65.0 |
| idea-sdk-lab | 未发现探针源码或产物 | 待测 | 未执行 |

<a id="class-check"></a>
## 2026-12-17 C2 重编译后核验

用户反馈已重新编译。三个模块均以 src 为源码根，源码位于各自的 src/lab/SdkProbe.java。Temurin 25 的 javap 核实 out/production 各模块的类名均为 lab.SdkProbe，已无原先的 main.java.lab.SdkProbe。助手使用独立模块类路径从命令行运行现有产物。

| 模块 | 实际 Class 头 | 运行 JDK | java.class.version | 结果 |
| --- | --- | --- | --- | --- |
| legacy8 | 52.0 | Zulu 8 | 52.0 | PASS |
| modern21 | 65.0 | Temurin 21 | 65.0 | PASS |
| idea-sdk-lab | 69.0 | Temurin 25 | 69.0 | PASS |
| legacy8 | 52.0 | Temurin 25 | 69.0 | PASS |

modern21 的文件时间早于另外两个模块，能确认现有产物正确，无法仅凭时间认定三份均在同一次构建中重新生成。另在临时目录用同一 Temurin 25 javac 分别编译实验项目 src/lab 下的源码和课程 Maven 示例 src/main/java/lab 下的源码，cmp 确认本例两份 lab/SdkProbe.class 逐字节相同。未修改实验项目。

**续学位置**　[核对 Application JRE](experiments.md#app-jre)，并补记编译器选项。命令行运行未覆盖 IDEA 运行配置。D、E、正式理论与完整验收仍待完成。

在首次固定配置前，已核对 legacy8 采用 zulu-1.8，语言和目标均为 8。当时只有三个临时项，其中一项使用旧主类。正式运行结果见下。

<a id="app-legacy8-zulu8"></a>
## 2026-12-17 C2-2.1 首个 IDEA Application 配置通过

用户回传 IDEA 运行控制台结果，非命令行对照。配置：`legacy8 - Zulu 8`，目标主类 `lab.SdkProbe`。

| 证据 | 实测 |
| --- | --- |
| java.version | 1.8.0_442 |
| java.vendor | Azul Systems, Inc. |
| os.arch | aarch64 |
| java.class.version | 52.0 |
| class.file.version | 52.0 |
| probe | PASS |

`java.home` 尾部为 `Contents/Home/jre`，符合该 JDK 8 安装的运行时布局；`JAVA_HOME` 指向 jenv 的 Zulu 8 条目。二者来自不同渠道，不用 `JAVA_HOME` 判断实际启动 JVM。不记录个人绝对路径；未回传完整启动命令或退出码，不记录为已核验。

下一步：[复制配置，只更换运行 JRE 为 Temurin 25](experiments.md#app-legacy8-temurin25)。其他两组 IDEA 运行、编译器选项、D、E 及理论仍待验收。

<a id="app-legacy8-temurin25-result"></a>
## 2026-12-17 C2-2.2 legacy8 在 Temurin 25 上运行通过

用户回传 IDEA Application 控制台结果：`java.version=25.0.5.1`，供应商 Eclipse Adoptium，架构 aarch64，`java.class.version=69.0`，`class.file.version=52.0`，`probe=PASS`。`java.home` 指向 Temurin 25，继承的 `JAVA_HOME` 仍指向 jenv 的 Zulu 8 条目；不归档本机绝对路径。没有回传启动命令和退出码，未核验这两项。

与 [Zulu 8 基线](#app-legacy8-zulu8) 比较，运行 JVM 从 8 变为 25，实际加载的探针字节码版本仍是 52.0。结论限于该探针；相同的 class 版本不证明文件逐字节不变，也不保证任意 Java 8 应用兼容 JDK 25。

下一步：[在 IDEA 运行 modern21 和 idea-sdk-lab 各自的目标版本](experiments.md#app-native-21-25)。

<a id="app-native-results"></a>
## 2026-12-17 C2-2.3 两个原生目标的 IDEA Application 配置通过

用户回传原生 IDEA 实验工程两个运行配置的探针输出。均为 Eclipse Adoptium、aarch64，继承的 `JAVA_HOME` 仍指向 Zulu 8；不归档本机绝对路径。

| 模块 | 实际 java.version | java.class.version | class.file.version | probe |
| --- | --- | --- | --- | --- |
| modern21 | 21.0.13.1 | 65.0 | 65.0 | PASS |
| idea-sdk-lab | 25.0.5.1 | 69.0 | 69.0 | PASS |

连同 [Zulu 8 基线](#app-legacy8-zulu8) 与 [legacy8 在 Temurin 25 上的对照](#app-legacy8-temurin25-result)，C2-2 四组 IDEA Application 运行全部通过。结果验证运行 JVM 和实际加载的探针产物，不据此推断编译器版本、实际编译参数或 IDE Terminal 使用的 Java。未回传启动命令或退出码，不标记为已核验。

C2 尚待[只读核对编译器选项](experiments.md#c2-compiler-checkpoint)，并完成 IDE Terminal 对照。D、E 及正式理论验收不变。

<a id="c2-compiler-result"></a>
## 2026-12-17 C2 Java 编译器选项核对通过

用户的 IDEA「Java 编译器」页面截图确认：使用 Javac；「使用 --release 选项进行交叉编译（Java 9 及更高版本）」已勾选；「尽可能使用模块目标 JDK 中的编译器」已勾选。项目字节码目标为 25，按模块覆盖 `legacy8=8`、`modern21=21`，全局附加命令行形参输入框为空。只读核对，没有要求更改配置或重编译；未归档截图。

复选框表示在适用时选择编译器或交叉编译选项，不证明每次都用了 --release，也不能据此认定此前实际 javac 版本或完整参数。JDK 8 的 javac 不支持 --release。四组 Application 已验收；下一步 [IDE Terminal 对照](experiments.md#c2-idea-terminal)，D、E 及理论仍待完成。


<a id="c2-terminal-result"></a>
## 2026-12-17 C2 收尾：IDE Terminal 与 Application 对照通过

用户在同一隔离项目 `idea-sdk-lab` 的 IDEA Terminal 回传实际命令输出。终端使用经典引擎和 zsh；截图可见区域未见「将项目 JDK 添加到 PATH」，不据此断言所有版本都没有该选项。

| 检查 | 本机实测 |
| --- | --- |
| `jenv version` / `JAVA_HOME` | 全局选中 Zulu 8u442；环境变量同样指向 Zulu 8 |
| `java` / `javac` | 由 jenv shims 解析，均为 1.8.0_442 |
| `mvn` / `mvn -version` | Homebrew Maven 3.9.15；启动 JVM 为 Azul Zulu 1.8.0_442，aarch64 |
| 同工程 Application 对照 | 显式 Temurin 25 的配置实际使用 25.0.5.1；进程环境中的 `JAVA_HOME` 仍指向 Zulu 8 |

Project SDK 为 25 并不保证 Terminal 或命令行 Maven 使用 25。Application 的 JVM 以探针实际输出为准，CLI Maven 的 JVM 以 `mvn -version` 为准；后者不代替 IDEA Maven Runner 或 Importer 验收。没有上传截图或本机绝对路径。C2 通过，D、E（最终环境复核）及正式理论待验收。


<a id="d1-import-result"></a>
## 2026-12-17 D1：独立 Maven 实验项目导入成功

用户确认独立 Maven 实验项目导入成功，并回报 Maven 导入与运行相关 JDK 设置为「使用项目 SDK（Temurin 25）」。这是界面设置及导入结果，不是 Importer 或 Runner 进程 JVM 的实测。IDEA 选用的 Maven 分发（内置或外部）、模块有效语言级别及 Maven 产物尚待核对；内置终端的 Homebrew Maven 3.9.15 不能代替 IDEA Maven 分发证据。

保持导入设置与当前 Runner 继承配置，先从 Maven 工具窗口执行两条 evaluate，核对该配置实际启动的 JVM。以后仅在此隔离项目切换 Runner 做对照并恢复原设置。


<a id="d2-runner25-result"></a>
## 2026-12-17 D2：IDEA Maven Runner 的 Temurin 25 实测通过

在隔离 Maven 项目中，Runner 保持「使用项目 SDK」。用户从 Maven 工具窗口分别执行两条 evaluate，`java.version` 返回 `25.0.5.1`，`java.home` 指向 Temurin 25 的安装目录。两条均有预期输出，未单独提供退出码。与同机 IDEA Terminal 的 Homebrew Maven 使用 Zulu 8 形成对照。

两次 JVM 都提示 IDEA 随附 Maven 库中的 Guice 5.1.0 调用了即将移除的 `sun.misc.Unsafe::staticFieldBase`。警告未阻止本次属性读取，不是探针源码调用；日志路径表明加载了 IDE 随附 Maven 的库，但没有报告 Maven 软件的确切版本。本步不验证 Importer、编译目标或 Zulu 8 Runner。下一步保持 Runner 不变，从 Maven 工具窗口执行 `clean compile`，再核对 `target/classes/lab/SdkProbe.class` 的 Class 主、次版本。


<a id="d3-class52-result"></a>
## 2026-12-17 D3：Maven 输出目录的 Class 文件检查

用户在隔离 Maven 项目目录内，使用 Temurin 25 的 `javap -verbose` 读取 `target/classes/lab/SdkProbe.class`，回传 `minor version: 0`、`major version: 52`。Java 8 字节码产物已核对，未误用 IDEA 原生构建的 `out` 目录。D2 已独立核实当前 Runner JVM 为 Temurin 25。随后用户补交本轮 `clean compile` 日志：执行 clean，compiler:3.13.0 重新编译 1 个源文件（`javac [debug release 8]`）到 `target/classes`，最终 `BUILD SUCCESS`。源码/目标 8 过时为警告；示例没有资源目录，跳过资源处理属正常。结合 Runner 设置未切换、D2 进程实测及产物头，确认 Maven 在 Temurin 25 下生成 Java 8 字节码。未据此推断具体 javac 可执行文件路径或普遍的应用兼容性。下一步做 Zulu 8 Runner 对照，再恢复原「使用项目 SDK」。


<a id="d4-runner8-result"></a>
## 2026-12-17 D4：IDEA Maven Runner 的 Zulu 8 实测通过

用户在隔离 Maven 项目切换 Runner 后回传两条 evaluate 结果：`java.version=1.8.0_442`，`java.home` 指向 Azul Zulu 8 安装目录内的 `jre`。结合 D2，确认 IDEA Maven Runner 可分别运行在 Temurin 25 与 Zulu 8；固定 Java 8 目标的构建和产物证据来自 D3 的 Temurin 25 Runner，不声称已在 Zulu 8 Runner 重新构建。未回传 Runner 恢复状态；下步复核恢复为「使用项目 SDK（Temurin 25）」和独立终端全局 Zulu 8/export，正式理论仍待验收。


<a id="e-shell-result"></a>
## 2026-12-17 E：独立终端环境复核通过

用户回传 macOS 独立终端输出：jenv 从全局版本文件选择 Zulu 8u442；`JAVA_HOME` 指向该 jenv JDK；`java -version` 确认 Azul Zulu 1.8.0_442、aarch64。结合 C2，两个终端观测均保留 Zulu 8，与 IDEA Application 和 Maven Runner 可以显式使用 Temurin 25 不冲突。不记录本机绝对路径。仅余 Maven Runner 是否复原至「使用项目 SDK（Temurin 25）」待用户确认，可并行进行四道正式思考题。


<a id="e-restored"></a>
## 2026-12-17 E：Runner 恢复确认，A–E 实操通过

用户确认已恢复独立实验项目 Maven Runner 的 JRE（原设置为「使用项目 SDK（Temurin 25）」）。这是用户确认的设置恢复，未要求重跑 Maven。E 的独立终端证据见上。核心实操通过，正式理论尚在进行，完整验收未勾选。

<a id="theory-q1"></a>
## 2026-12-17 正式思考题第 1 题：7/10

正确区分了题设 JBR 21、终端 jenv Zulu 8，以及 Project SDK 默认和显式 Module SDK 覆盖。误将 legacy8 模块的 SDK 8 当作应用运行 JVM；题设显式指定 Application JRE 25，应使用 25。模块和运行时是不同设置，课程已有 legacy8 Class 52.0 在 Temurin 25 上运行的实测。IDE 设置不会自动更改 macOS 独立终端的 jenv 全局选择；IDE 内置终端则要结合自己的 PATH 和 shell 配置判断。第 2–4 题待答。


<a id="theory-q2"></a>
## 2026-12-17 正式思考题第 2 题：9/10

正确判断普通 Java 8 产物为 Class 52.0，并指出较新 javac 也能产出该版本，Class 头不证明具体编译器。正确区分 source/target 与 release 对平台 API 的约束。反馈：实际写法为 `-source 8 -target 8` 或 `--release 8`，两组不混用；后者在支持该目标的较新 javac 上限制语法、字节码和目标版本可用的 Java 平台 API，不约束第三方库。JDK 8 的 javac 没有 `--release`。IDEA 的「尽可能使用模块目标 JDK 中的编译器」可能影响实际选择，仍需看实际构建证据。累计 16/20，第 3–4 题待答。


<a id="theory-q3"></a>
## 2026-12-17 正式思考题第 3 题：9/10

正确区分 Runner 25（执行 Maven 目标的 JVM）、Importer（同步 Maven 项目模型，不决定目标执行 JVM 或字节码目标）和 POM release 8（编译目标；可用较新 javac 时还限制源级别和 Java 平台 API）。能以 Maven 工具窗口启动命令中的 Java 路径及 `javap` 检查 `target/classes` 取证。补充：Importer 的 Internal JRE 不等于已查明具体版本；IDEA Terminal 是 IDE 启动的 shell，可受终端设置影响，`mvn -version` 的 Zulu 8 只说明该 shell 中 CLI Maven 的 JVM。若启动命令未显示，可像实测一样从工具窗口查 `java.version` 和 `java.home`；产物需对应本轮构建。累计 25/30，第 4 题待答。


<a id="theory-q4"></a>
## 2026-12-17 正式思考题第 4 题：7/10

正确提出两项目分别设置 Project SDK、语言级别与编译目标，让 Maven Runner 继承项目 SDK，并用目录级 jenv 隔离终端；识别 POM 应作为团队的一致构建约定。仍需显式核对 Application JRE，避免旧运行配置单独覆盖；确认 jenv 别名已注册及 `JAVA_HOME` 同步。

CI 不能只靠 POM release：显式安装并选用预期 JDK，核对 `java -version` 和 Maven 报告的实际 JVM，执行构建/测试，抽查产物版本；若承诺支持 Java 8，应验证真实 Java 8 下运行。说明实际 JDK 8 的 javac 不直接支持 `--release`；需使用适配的插件版本或 source/target。团队可提交 POM、Wrapper、CI 定义，以及不含绝对路径或凭据的共享运行配置；`.java-version` 是否共享取决于团队是否采用相同约定，个人 JDK 路径及 workspace 不提交。恢复方案原答未覆盖：恢复 Runner/运行配置、撤销仅为实验增加的目录级或 shell 覆盖，并复核原项目与独立终端的环境，不改全局 JBR、Importer 或 jenv。

首次合计 **32/40**（7、9、9、7），A–E 实操已通过。待补充验收：给 Java 8 项目列出 CI 的 JDK 选择、验证和构建/测试步骤；说明不用改全局设置如何撤销临时本地覆盖并验证恢复。首次分数保留，补充另记。


<a id="theory-ci-supplement"></a>
## 2026-12-17 补充验收：恢复已答对，CI 运行时待复核

用户正确提出在实验副本用 `jenv local --unset` 移除本次新增的目录覆盖，并将 Maven Runner 恢复至原「使用项目 SDK」后验证输出。恢复的最后一步应在独立终端家目录确认 `jenv version`、`JAVA_HOME` 和 `java -version` 仍为 Zulu 8；若验证 IDEA Runner，则从 Maven 工具窗口读 JVM，不能用终端结果代替。实操恢复此前已确认，无需重新执行。

用户列出发行版选型维度并说明未学习 CI 脚本。此处只核对运行时，不考 YAML：CI 在自己的 runner 安装已选定的 JDK 8 并选择它，检查 `java -version` 与 `mvn -version`（或使用项目 Wrapper 的 `./mvnw -version`），再用同一个 Maven 入口执行 `clean verify`（不跳过测试）。若测试插件另行指定 JVM，还需核对实际测试进程。参考 [GitHub Actions 的 Maven 构建指南](https://docs.github.com/en/actions/tutorials/build-and-test-code/java-with-maven)。复核题：如果 `java -version` 表明 8、`mvn -version` 表明 25，即使 `release=8` 且构建成功，是否达到了「在真实 JDK 8 上构建并测试」的要求？先改哪一层，再做什么？首次 32/40 保留，补充待完成。


<a id="theory-ci-recheck"></a>
### CI 复核首次回答：运行时边界待纠偏

用户正确指出 Maven 报告的 25 是 Maven 自身 JVM，且 release 8 可限制源级别、字节码和 Java 平台 API；但据此判定已完成真实 JDK 8 构建和测试，这一结论不成立。POM 目标不更换 Maven 或测试 JVM。无独立配置或证据时不能声称测试使用 8；若测试 JVM 单独指定，也只能据该进程记录判定。要满足本题要求，先修正 CI 启动 Maven 的环境（将 `JAVA_HOME` 和 PATH 对齐到 JDK 8，检查同一入口的 Maven 版本输出），再构建和验证实际测试 JVM；保留原编译目标。本机实验 D3 已显示 Maven Runner 25 与 Class 52.0 能同时成立。补充尚未通过，A–E 实操通过和首次 32/40 不变。


<a id="section-complete"></a>
## 2026-12-17 最终补充通过，第 2.3 节完整验收

用户正确说明：`javap` 读到 Class 52.0 表示被检查的文件是 Java 8 字节码格式，而 `mvn -version` 报告 Java 8 表示该 Maven 进程由 Java 8 启动。前者不能证明实际编译器、整套应用兼容性或测试 JVM；后者不证明产物目标或测试已运行。结合此前的恢复答案与 A–E 实测，补充验收通过；首次四题 **32/40** 保留，理论及完整验收均通过，第二章两项进度各 **3/7**。F 保留选做；下一节为 2.4 Maven Toolchains，未开始。未新增真实项目配置或运行 CI。
