# 2.5 验收记录

2026-12-22 · 学员已完成 ct.sym 选做与核心实验 A、B、C 的实操。B1 与 B3 补充验收通过。首次四题合计 29/40（72.5%），[综合补充验收](#final-review) 8.5/10，理论及本节完整验收通过。两次成绩分开保留。

## 实验复核

macOS arm64，Zulu 8u442，Temurin 21.0.13.1、25.0.5.1。分别以 25 和 21 作为现代编译器运行 [verify.zsh](examples/verify.zsh)，两次均输出 `checks=PASS`。使用临时目录，未更改全局配置。

| FlipProbe 编译方式 | Class | 调用点的返回描述符 | Zulu 8 运行 |
| --- | --- | --- | --- |
| Zulu 8 原生 | 52.0 | `Ljava/nio/Buffer;` | `value=42` |
| 21 或 25，`-source 8 -target 8` | 52.0 | `Ljava/nio/ByteBuffer;` | `NoSuchMethodError: java.nio.ByteBuffer.flip()Ljava/nio/ByteBuffer;` |
| 21 或 25，`--release 8` | 52.0 | `Ljava/nio/Buffer;` | `value=42` |

两次仅指定 source/target 的产物在各自的现代 JVM 上均打印 42。编译器对旧目标发出警告，单独使用 source/target 时还警告引导类路径未配置。两套现代编译器对 StripProbe 在 release 8 下均报 `cant.resolve.location.args`，指向 strip。改用 release 11 后编译成功，在对应的 21/25 上均输出 `Java`。未在 JDK 11、CI 或业务应用上运行。

<a id="flip-feedback"></a>
## 2026-12-18 · 开场随堂题讲评

学员识别出返回类型和参数可能影响方法解析，能列出引用的类、方法名、参数及返回类型。尚未确定本例实际变化，也未确定忽略返回值时编译器如何处理。此题不计正式分。

本例的运行环境是 Java 8。JDK 25 仍有 flip，两边都无参数。Java 8 的 ByteBuffer 继承 Buffer.flip，返回 Buffer。Java 9 起 ByteBuffer 覆盖它，返回 ByteBuffer。解析时从符号引用指定的类开始按名称和描述符查找，允许匹配继承的方法。

助手用 javac 25.0.5.1 重新编译 [FlipProbe](examples/src/main/java/lab/FlipProbe.java)，用 javap -v 比较调用点。以下省略常量池编号。

```text
-source 8 -target 8
13: invokevirtual  java/nio/ByteBuffer.flip:()Ljava/nio/ByteBuffer;
16: pop

--release 8
13: invokevirtual  java/nio/ByteBuffer.flip:()Ljava/nio/Buffer;
16: pop
```

两份都记录返回类型。调用正常返回后，[pop](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-6.html#jvms-6.5.pop) 才丢弃栈顶引用。第一份在 Zulu 8u442 上解析方法失败，执行不到 pop。第二份成功，输出 `value=42`。下一步由学员完成[实验 A](experiments.md#first)并解释这两条指令的先后关系。

<a id="parent-flip"></a>
## 2026-12-18 · 父类引用随堂题

三个判断都正确。学员预测 `parent.flip()` 返回描述符为 `Ljava/nio/Buffer;`，在 Java 8 可运行，编译时按变量的声明类型查找。补充精确表述：`Buffer parent = buffer;` 是引用的拓宽转换。两个变量指向同一对象，原变量的声明类型与对象的运行时类型都未改变。编译期确定调用声明，运行时在解析成功后按虚方法分派规则选择实现。此题不计正式分。

助手用 Temurin 25.0.5.1 编译[同一对象的两次调用](experiments.md#reference-types)。仅用 source/target 8 时，Zulu 8u442 输出 `sameObject=true` 和 `parent=42`，到第二次调用 `buffer.flip()` 才报 NoSuchMethodError，退出码 1。另在临时副本只保留父类引用调用，Java 8 正常退出，退出码 0。改用 release 8 后两次读取均为 42，退出码 0。两种编译方式生成的主版本均为 52。

<a id="ct-sym-result"></a>
## 2026-12-18 · 历史 API 来源随堂题

学员推断 JDK 内置了历史版本信息，方向正确。讲评补充了存储形式和查找过程。OpenJDK 的 `lib/ct.sym` 保存受支持旧平台的 API 签名，编译器可直接查找目标版本的声明。此题不计正式分。

助手在 Temurin 25.0.5.1 上[查看签名并编译](experiments.md#ct-sym)。`javac --release 8 -verbose` 实际加载了 `/8/java.base/java/nio/ByteBuffer.sig` 和 `/8/java.base/java/nio/Buffer.sig`。用 javap 查看签名副本，ByteBuffer 继承 Buffer，后者声明 `public final java.nio.Buffer flip();`。调用点为 `ByteBuffer.flip:()Ljava/nio/Buffer;`。本机已有 JDK 8，未另建仅含 JDK 25 的离线系统。学员操作见下方分步记录。

<a id="ct-sym-list"></a>
## 2026-12-18 · 学员查看 ct.sym 通过

学员回传 Temurin 25 下 `ls -lh` 显示约 10 MB，`jar tf` 前 30 项包含 `8/java.activation/javax/activation/CommandMap.sig` 等签名。已验证归档可读。

助手另用同一份 FlipProbe 和 Temurin 25.0.5.1 的 `javac -verbose` 核对了五个编译目标。表中为日志路径的首段，未运行五套 JVM。

| --release | Buffer.sig | ByteBuffer.sig |
| --- | --- | --- |
| 8 | 8 | 8 |
| 9、10 | 9ABC | 9A |
| 11、12 | 9ABC | BC |

<a id="ct-sym-groups-result"></a>
## 2026-12-18 · 学员筛选签名与预测加载路径

学员提交了两个类的 12 条归档路径，第二步操作通过。三道观察题不计正式成绩。

1. 找对了公共路径 `java.base/java/nio/`，漏写版本前缀 `8/`。两个 Java 8 条目都在 `8/java.base/java/nio/`。
2. 正确识别 Java 9 和 10 共享 `9A/java.base/java/nio/ByteBuffer.sig`。
3. 正确预测 Java 11 的 Buffer 对应 `9ABC`，ByteBuffer 对应 `BC`。两组都包含代表 11 的 `B`。

助手用 Temurin 25.0.5.1 对同一份 FlipProbe 复核。release 11 日志与两项预测一致，调用描述符返回 ByteBuffer。release 8 两项从 `8/` 加载，调用描述符返回 Buffer。仅编译和反汇编，未启动 Java 11。

<a id="ct-sym-load11"></a>
## 2026-12-18 · 学员核对 Java 11 目标的签名加载

学员回传 `javac --release 11 -verbose` 的两条加载日志，路径均与预测一致。

```text
[正在加载/BC/java.base/java/nio/ByteBuffer.sig]
[正在加载/9ABC/java.base/java/nio/Buffer.sig]
```

两组均含代表 11 的 B。已确认编译器读取的签名。调用描述符的核对结果见下。

<a id="ct-sym-compare-result"></a>
## 2026-12-18 · 学员比较两份 Class，四题判断正确

学员回传两组 javap 输出，均在偏移 13 处调用 flip，随后在偏移 16 处执行 pop。下表前两行的主版本和返回类型来自学员输出，最后一列及第三行来自助手在临时目录中用 Temurin 25.0.5.1 重新编译同一份 FlipProbe、用 Zulu 8u442 运行的对照。

| 编译方式 | 主版本 | flip 返回类型 | 助手在 Java 8 的实测 |
| --- | --- | --- | --- |
| `--release 11` | 55 | ByteBuffer | 主类加载时 UnsupportedClassVersionError，退出码 1 |
| `--release 8` | 52 | Buffer | value=42，退出码 0 |
| `-source 8 -target 8` | 52 | ByteBuffer | 在 flip 调用处 NoSuchMethodError，退出码 1 |

学员正确读出两组版本与返回类型，识别出未使用的返回值要丢弃，并正确预测 Java 8 无法加载 55.0。第 3 题补充区分生成与执行。javac 生成调用和 pop 指令，JVM 执行调用。方法正常返回后，pop 才丢弃栈顶引用。本例主类自身版本过高时，JVM 在进入 main 之前已拒绝加载。详见 [JVMS §5.3.5](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-5.html#jvms-5.3.5) 与 [pop 指令](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-6.html#jvms-6.5.pop)。

随堂观察不计正式分。Java 8 目标的签名加载日志随后在[实验 A](#experiment-a-result)补齐。两种 release 的对照与实验 A 的两份 52.0 对照分别记录。

<a id="ct-sym-declarations-result"></a>
## 2026-12-18 · 学员核对 Java 8 的 flip 声明

学员从 Java 8 的两份签名中读出下列声明和描述符，第四步通过，观察题 2/2，不计正式分。

```text
public abstract class java.nio.Buffer {
  public final java.nio.Buffer flip();
    descriptor: ()Ljava/nio/Buffer;
public abstract class java.nio.ByteBuffer extends java.nio.Buffer implements java.lang.Comparable<java.nio.ByteBuffer> {
```

两题均正确。Buffer 声明 flip，ByteBuffer 继承了这个公开方法。final 禁止子类重写，仍允许继承和调用。此前在调用点看到的 `ByteBuffer.flip:()Ljava/nio/Buffer;` 中，ByteBuffer 是方法引用指定的查找起点，声明可以在父类中找到。

助手另核对了 Temurin 25 中 `9ABC` 的 Buffer.sig，flip 已无 final。对照 [Java 9 Buffer](https://docs.oracle.com/javase/9/docs/api/java/nio/Buffer.html#flip--) 和 [Java 9 ByteBuffer](https://docs.oracle.com/javase/9/docs/api/java/nio/ByteBuffer.html#flip--)，子类覆盖时可将返回类型细化为 ByteBuffer。此项与学员直接读取的 Java 8 签名分开记录。

<a id="experiment-a-result"></a>
## 2026-12-18 · 学员实验 A 通过，ct.sym 证据补齐

学员回传了引导类路径及旧目标警告、两条签名加载日志和两个调用点。Java 8 目标签名路径为 `8/java.base/java/nio/ByteBuffer.sig` 与 `8/java.base/java/nio/Buffer.sig`。

| 编译参数 | 主版本.次版本 | 调用点 |
| --- | --- | --- |
| `-source 8 -target 8` | 52.0 | `ByteBuffer.flip:()Ljava/nio/ByteBuffer;` |
| `--release 8` | 52.0 | `ByteBuffer.flip:()Ljava/nio/Buffer;` |

四题判断方向正确，随堂讲评不计正式分。学员识别出相同版本和不同返回类型，指出未设置引导类路径的风险，并判断主版本不足以验收兼容性。补充两处表述。

- `-source 8` 已约束源码语言规则。两组的 `buffer.flip()` 语法相同。仅指定 source/target 时，编译器仍可能依据较新平台的 API 声明生成调用。旧版本选项的过时警告与引导类路径警告含义不同。
- 主版本 52 只符合 Java 8 支持的主版本范围。类文件格式、依赖及实际加载过程仍需验证。即使类成功加载，执行到具体调用时仍可能解析失败。

助手在隔离目录复核了[实验 B](experiments.md#runtime)。Zulu 8u442 运行 target 时 flip 报 NoSuchMethodError，退出码 1。运行 release 时输出 42，退出码 0。同一份 target 在 Temurin 25 上输出 42，退出码 0。

<a id="experiment-b-result"></a>
## 2026-12-18 · 学员实验 B 三组实操通过

学员回传 Zulu 8u442 版本和三组运行结果。B3 按实验命令使用 J25，未单独回传该进程的版本输出。

| 组别 | 产物 | 运行环境 | 结果 | 退出码 |
| --- | --- | --- | --- | --- |
| B1 | target | Java 8 | `NoSuchMethodError: java.nio.ByteBuffer.flip()Ljava/nio/ByteBuffer;`，FlipProbe.java 第 9 行 | 1 |
| B2 | release | Java 8 | `value=42` | 0 |
| B3 | target | Java 25 | `value=42` | 0 |

随堂讲评不计正式分。

1. 退出码判断正确，日志同时给出了异常和正常输出。
2. B1 与 B2 固定运行时，改变编译参数。学员识别出平台 API 范围的差异。B1 也设置了 target 8，两份 Class 均为 52.0，但要求的 flip 返回类型不同。
3. B1 与 B3 固定产物，改变运行时。学员沿用第 2 题的回答，尚未独立说明这个变量。两次调用都要求 `()Ljava/nio/ByteBuffer;`。Java 8 只有返回 Buffer 的版本，Java 25 能解析该调用。后续见[补充验收](#runtime-followup)。
4. 学员正确判断 CI 可能漏报，提出用 JDK 8 编译测试或使用现代编译器配 release 8。补充后一种方案仍需用真实 Java 8 运行候选产物并覆盖关键依赖。此处是方案讨论，未执行 CI。

<a id="experiment-c-result"></a>
## 2026-12-18 · 学员实验 C 通过

学员回传 [StripProbe](examples/src/main/java/lab/StripProbe.java) 的两组结果。两次使用同一套现代编译器，改变目标平台。

| 编译目标 | 编译结果 | 运行结果 |
| --- | --- | --- |
| `--release 8` | 第 5 行找不到 String.strip()，1 个错误、3 个警告，退出码 1 | 未运行 |
| `--release 11` | 退出码 0 | 按实验命令用 Java 25 运行，打印 `Java`，退出码 0 |

随堂讲评不计正式分。第 1、2 题正确，学员区分了编译失败与运行失败，指出 strip 从 Java 11 引入。第 3 题抓住了目标平台是否有可用声明。Java 8 可以解析继承的 Buffer.flip()，且示例丢弃返回值。ByteBuffer 返回自身类型的覆盖从 Java 9 开始，Java 25 延续这一声明。第 4 题结论正确，补充原因如下。

实验中的 javac 25 能生成 Java 11 目标产物。生产 JVM 仍为 Java 8，只支持到 52.0，加载不了 55.0。部署需保留 release 8 并采用符合业务空白处理要求的兼容实现。另见[参考答案](solutions.md)。

助手另用 Temurin 25.0.5.1 在新临时目录编译同一源码，javap 确认 release 11 产物为 55.0。该文件在 Java 25 运行成功，在 Zulu 8u442 报 UnsupportedClassVersionError，退出码 1，尚未执行 main。学员未回传这一额外运行，未执行生产部署。

<a id="runtime-followup"></a>
## 2026-12-18 · 实验 B 运行时差异补充验收通过

学员指出 Java 8 与 Java 25 可用的 flip 返回类型不同，识别出目标方法描述符无法匹配是 B1 失败的原因。结合此前继承关系的作答和 B1、B3 日志，核心判断通过。以下两点已讲评，留待正式练习巩固。

- Java 8 的 ByteBuffer 继承了 Buffer.flip()，能找到返回 Buffer 的版本。缺少的是调用点要求的 `flip:()Ljava/nio/ByteBuffer;`。
- 本例 javac 25 编译时看到了 JDK 25 的平台声明。source 和 target 不指定运行时。B1、B3 用不同的 java 启动同一份 Class，各自的运行时类库决定能否解析该方法引用。

助手另在临时目录只编译一次，核对主版本 52 和上述调用描述符。使用 Zulu 8u442 启动同一文件时得到 NoSuchMethodError，退出码 1。使用 Temurin 25.0.5.1 启动时输出 value=42，退出码 0。此次补充不计入[正式四题](exercises.md)成绩。

<a id="theory-q1"></a>
## 2026-12-18 · 正式理论第 1 题，首次 7/10

本题按两项判断各 2 分、两项工程验证各 3 分评阅。

| 小问 | 得分 | 作答与讲评 |
| --- | --- | --- |
| 能否推断编译器版本 | 2/2 | 正确否定。现代 javac 也能生成 52.0。具体由 target 控制目标格式，source 控制语法，release 同时约束目标平台 API。 |
| 能否推断 Java 8 一定能运行 | 2/2 | 正确举出高版本编译器仅设置 source/target 时可能引用不兼容 API。 |
| 如何确认当次编译器 | 1/3 | 提出查看 javac、java 和 Class 版本。当前终端的命令只能说明当前选中的工具。需用产物关联的构建日志，核对实际编译工具链、编译器路径与当次版本。参见 [2.4 的构建证据](../lesson02-04/assessment.md#b-local-result)。 |
| 如何验证交付兼容性 | 2/3 | 提出用 JDK 8 重新编译、运行并做功能和兼容性测试。需保留原始候选制品，带上实际运行依赖，在真实 Java 8 测试关键路径。重新编译可作对照，但会改变验证对象。 |

助手在临时目录对同一份 FlipProbe.java 分别编译，用 Zulu 8u442 运行两份 52.0。Temurin javac 25.0.5.1 仅指定 source/target 8 时，调用要求返回 ByteBuffer，运行报 NoSuchMethodError，退出码 1。Zulu javac 8u442 原生重编后，调用要求返回 Buffer，打印 value=42，退出码 0。此对照仅验证本例，不涉及实际业务交付。

<a id="theory-q2"></a>
## 2026-12-21 · 正式理论第 2 题，首次 6.5/10

本次按课堂展开的五个小问各 2 分评阅。

| 小问 | 得分 | 作答与讲评 |
| --- | --- | --- |
| 方法声明 | 2/2 | 正确区分 Java 8 的 Buffer 和 Java 25 的 ByteBuffer 返回类型。前者来自父类继承，后者是协变覆盖。 |
| 方法描述符 | 2/2 | 写出了两条完整调用引用。冒号后的 `()Ljava/nio/Buffer;` 和 `()Ljava/nio/ByteBuffer;` 均正确。 |
| 忽略返回值 | 1/2 | 知道结果会被丢弃。还需说明返回类型参与方法解析，解析失败时无法执行 pop。编译器生成指令，JVM 执行指令。 |
| 重载与描述符 | 0/2 | 本次未答。已补充[源码重名冲突与 Class 桥接方法](theory.md#source-signature)，未据讲评认定已掌握。 |
| 修复与验证 | 1.5/2 | 目标平台和实机测试方向正确。选项需连写为 `--release`。保留 JDK 25 生成的同一制品，交给 Java 8 测试。 |

助手在临时目录用 javac 25.0.5.1 验证：仅返回类型不同的两个 read() 声明报重复定义。javap 显示 ByteBuffer 中返回 Buffer 的桥接方法转调返回 ByteBuffer 的实现。对题中容量 10 的 Demo，`javac -- release 8 Demo.java` 报无效标记，退出码 2。改为 `javac --release 8 Demo.java` 后用 Zulu 8u442 运行同一产物输出 42。未运行 CI。这些结果不计为学员补答。

<a id="theory-q3"></a>
## 2026-12-21 · 正式理论第 3 题，首次 8/10

本题用同一个 CompatibilityDemo 先执行 `"  Java  ".strip()`，再对容量为 10 的 ByteBuffer 写入 42、调用 flip 并读取。编译器为 javac 25，部署目标为 Java 8。五个小问各 2 分。

| 小问 | 得分 | 作答与讲评 |
| --- | --- | --- |
| release 8 编译 | 2/2 | 正确定位到 strip，Java 8 无该方法，编译失败。 |
| 两个调用的差异 | 1/2 | 已识别 Java 8 有 flip。原程序没有成功编译，无法进入运行阶段。单独消除 strip 问题后，release 8 会为此处的 flip 选择返回 Buffer 的描述符，Java 8 能正常执行。 |
| release 11 部署 | 1/2 | 编译成功的判断正确。主类版本 55.0 超过 Java 8 支持的 52.0，加载失败，尚未进入 main。 |
| source/target 8 | 2/2 | 正确预测编译成功、运行时先在 strip 处找不到方法。异常未捕获，后面的 flip 未执行。 |
| 保持 Java 8 | 2/2 | 按题中普通空格输入，trim、release 8 和在真实 Java 8 上验证可行。把向上转型理解为用父类引用调用 flip，保留原引用调用 put 和 get。无需这一步也能通过。 |

助手在独立临时目录使用 Temurin 25.0.5.1 和 Zulu 8u442 复核。原程序按 release 8 编译退出 1。release 11 产物在 8 上报 UnsupportedClassVersionError。仅 source/target 8 的产物报 NoSuchMethodError，指向 String.strip。两次启动均退出 1。将 strip 换成 trim 后，保留 `buffer.flip()` 和改用父类引用调用两种方案均在 release 8 下生成 52.0，运行依次打印 Java 和 42，退出 0。未运行 CI。

在 Java 25 上另做空白字符对照。字符串 `"\u3000Java\u3000"` 调用 [trim](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/String.html#trim()) 后长度为 6，调用 [strip](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/String.html#strip()) 后为 4。业务需要处理全角空格时须保留对应语义。本题实测和讲评不替代学员独立复述。

<a id="theory-q4"></a>
## 2026-12-22 · 正式理论第 4 题，首次 7.5/10

沿用五个小问各 2 分的评阅方式。首次成绩依次为 7、6.5、8、7.5，合计 29/40。补充验收单独记录。

| 小问 | 得分 | 作答与讲评 |
| --- | --- | --- |
| 版本和异常 | 1.5/2 | 正确识别 Java 17 和版本冲突，补充准确异常名 UnsupportedClassVersionError。 |
| 编译为何通过 | 1.5/2 | 识别出 JDK 21 能处理 61.0，release 8 管不到已有依赖。进一步区分编译器读类文件与运行时加载。release 不重编依赖，也不检查整个依赖树的字节码上限。 |
| CI 为何漏报 | 1.5/2 | 正确区分测试 JVM 25 与生产 JVM 8。题设中具体执行编译的是 Toolchain 的 javac 21，Maven 自身及测试进程才分别用 25。 |
| 检查与顺序 | 1/2 | 选对了目标测试 JVM 并提出核实版本。还需检查直接及传递运行时依赖，在原制品上执行触发依赖的业务路径，失败时停止发布。 |
| 修复路径 | 2/2 | 换用兼容依赖或请维护者提供支持 Java 8 的构建均可行。若需自研，应先确认许可和授权范围，优先依据公开契约实现，验证行为和传递依赖。 |

### 助手本机复核

[隔离脚本](experiments.md#dependency-check)在 macOS arm64 上用 Maven 3.9.15、Temurin 25.0.5.1 启动构建，编译插件选中 Temurin 21.0.13.1。自行编写的普通依赖按 release 17 构建，应用按 release 8 构建。包构建成功，javap 检查应用为 52、依赖为 61。未使用实际公司代码或第三方制品。

| 运行环境与路径 | 结果 |
| --- | --- |
| Java 25，调用依赖 | asset=42 |
| Zulu 8u442，仅启动 | 正常退出 |
| Zulu 8u442，调用原依赖 | 加载 lab.AssetUtils 时抛出 UnsupportedClassVersionError |
| Zulu 8u442，保留原应用 JAR，只替换为自有依赖的 Java 8 构建 | asset=42 |

本地 Maven 打包跳过测试，随后直接启动 JVM 做路径对照。没有执行真实 CI、生产部署或实际第三方依赖扫描。该复核不计为学员作答。

<a id="final-review"></a>
## 2026-12-22 · 综合补充验收 8.5/10

按[综合补充题](exercises.md#followup)的 3、2、5 分评阅。

| 项目 | 得分 | 依据及讲评 |
| --- | --- | --- |
| 发布决策与延迟加载 | 3/3 | 正确拒绝上线，识别 61.0 对应 Java 17，并说明登录未触发导出依赖，首次加载该类会报 UnsupportedClassVersionError。构建与生产使用不同 JDK 本身不构成否决理由，已知不兼容的运行时依赖足以阻断发布。 |
| 主类加载失败 | 1.5/2 | 正确判断无法启动并写出异常名。阶段只写到启动，需明确 Java 8 在加载 55.0 的主类时失败，尚未进入 main。 |
| 发布前检查 | 4/5 | 覆盖了直接与传递依赖、测试进程、交付制品、关键流程、替换或授权修改和失败阻断。缺少可执行的版本上限与修复后重新打包、重扫、复测的顺序，各扣 0.5 分。 |

学员已经能根据触发路径定位故障并制定基本的发布检查。保留两点提醒：Class 版本不能证明测试进程的 JVM，依赖升级也不能自动保证支持 Java 8。参见[补充题参考流程](solutions.md#release-checks)。

本轮助手复跑[本地隔离实验](experiments.md#dependency-check)，应用主版本 52、示例库主版本 61，Java 8 启动成功，调用时版本错误，更换库后输出 asset=42，脚本 checks=PASS。该结果与学员的方案作答分开记录。未执行实际业务系统的 CI、导出测试或生产发布。

结合已通过的 A–C 实操、四题首次作答与本次补充验收，认定第 2.5 节理论与完整验收通过。下一节为 2.6 字节码版本兼容性。

## 学员验收

- [x] 选做 ct.sym 第一步，查看文件和归档开头。
- [x] 选做 ct.sym 第二步，筛选签名并预测 Java 11 路径，已讲评 Java 8 路径前缀。
- [x] 选做 ct.sym 第三步，学员核对 Java 11 目标的签名加载日志。
- [x] 选做 ct.sym 第三步，两份 Class 的 flip 调用与四个观察题已核对。
- [x] 选做 ct.sym 第三步，已在实验 A 补核学员 Java 8 目标的两条签名加载日志。
- [x] 选做 ct.sym 第四步，查看 Java 8 签名中的继承关系和 flip 声明，两题均正确。
- [x] [实验 A](experiments.md#first) 提交两组版本与 flip 调用行，识别返回类型差异。
- [x] [实验 B](experiments.md#runtime) 三组实操与退出码核对通过。
- [x] [B1 与 B3 补充验收](#runtime-followup) 通过，已讲评继承的方法与运行时选择。
- [x] [实验 C](experiments.md#strip) 识别 Java 8 目标的编译错误，完成 Java 11 目标对照。
- [x] 正式理论第 1 题已评阅，首次 7/10。
- [x] 正式理论第 2 题已评阅，首次 6.5/10。
- [x] 正式理论第 3 题已评阅，首次 8/10。
- [x] 正式理论第 4 题已评阅，首次 7.5/10。
- [x] [综合补充题](exercises.md#followup)已评阅，8.5/10。
- [x] 能为最低运行环境是 Java 8 的应用设计依赖检查和运行测试。
- [x] 理论验收通过。
- [x] 完整验收通过。

上节仍待 [2.4 三道思考题](../lesson02-04/exercises.md)，两节分别记录。
