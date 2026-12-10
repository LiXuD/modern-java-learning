# 第 1.4 节学习验收记录

## 选择题（2026-12-10）

- 用户提交实际作答：B、C、A、B、C、C、A、D。
- 标准答案：B、C、A、B、D、C、A、D。
- 成绩：7/8（87.5 分），达到至少 7/8 正确的选择题验收门槛，通过。
- 错题：第 5 题，用户选 C（JLS），正确答案 D（JVMS）。

| 题号 | 实际作答 | 标准答案 | 结果 |
| --- | --- | --- | --- |
| 1 | B | B | 正确 |
| 2 | C | C | 正确 |
| 3 | A | A | 正确 |
| 4 | B | B | 正确 |
| 5 | C | D | 错误 |
| 6 | C | C | 正确 |
| 7 | A | A | 正确 |
| 8 | D | D | 正确 |

### 错题纠偏

JLS 定义 Java 源语言规则（如 Record 的声明、组件、构造器和访问器，JLS §8.10）；JVMS 定义 Class 文件格式及虚拟机执行约束（如 Record 属性结构，JVMS §4.7.30）。若研究编译后的实际产物，可使用 javap -v；实际观察不能代替规范。相关官方章节见 [JLS §8.10](https://docs.oracle.com/javase/specs/jls/se25/html/jls-8.html#jls-8.10)、[JVMS §4.7.30](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.7.30)。本次按仓库参考答案核分，不新增官方资料核验或实验实测声明。

## 思考题评审（2026-12-10）

形成性评分每题10分，总分14/30；保留原选择题7/8（87.5分）及实际作答，不合并分数。

| 题目 | 用户回答摘要 | 得分 | 评价 |
| --- | --- | ---: | --- |
| Record 版本核验 | 判断错误；官方核验无思路；指定编译版本、检查 Class 与运行环境、功能验证 | 4/10 | 判断和实验方向正确，但未明确 14/15 预览与16正式、没有按资料类型建立证据链或给出具体对照命令。 |
| Stream API 升级 | 不可无条件替换、实现不同；查 Javadoc、JEP；可修改列表指定 ArrayList | 6/10 | 基本判断正确；关键是 API 契约而非内部实现，缺少 Since 16、不可修改/UOE 与 Collectors.toList 不保证可修改性的明确结论及具体代码。 |
| 规范与实现 | 两观点错误；实现取决于 JDK 版本，认为规范可能变化；性能需功能与压力测试 | 4/10 | 结论正确，需区分编译策略与语义，补齐各类证据及具体对照实验；功能测试不等于性能测试。 |

## 纠偏与核验方法

1. 先拆分问题再查资料。Record：JEP 359/384/395 与 [Oracle 语言变化表](https://docs.oracle.com/en/java/javase/25/language/java-language-changes-summary.html) 确认 14/15 预览、16 正式；[JLS 8.10](https://docs.oracle.com/javase/specs/jls/se25/html/jls-8.html#jls-8.10) 查声明、字段、构造器与继承规则；[JVMS 4.7.30](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.7.30) 查 Class Record 属性；[Record API](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/Record.html) 查类库契约。JDK25 javac --release 11 编译 record 预期失败；--release 16 成功，javap -v 观察 major 60 及 Record 属性，JDK11 JVM（最高55）无法加载该 Class；JDK25 可运行简单示例。使用高版本编译器不代表新特性能回退到旧运行时。现有 JDK11 保留普通 DTO。
2. [Stream.toList](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/util/stream/Stream.html#toList()) 的 Since 为16，返回不可修改列表，调用修改方法抛 UnsupportedOperationException；[Collectors.toList](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/util/stream/Collectors.html#toList()) 不保证具体类型、可修改性。不是每个 API 都有独立 JEP，具体方法优先查 Javadoc Since。检查后续 add/remove/sort 等修改操作及类型假设，明确需要可修改列表时用 collect(Collectors.toCollection(ArrayList::new))（JDK8可用），或 new ArrayList<>(stream.toList())（16+）。验证功能和异常，不把不可修改等同深度不可变。
3. JEP280 是字符串拼接编译策略变化（9）；[JLS 15.18.1](https://docs.oracle.com/javase/specs/jls/se25/html/jls-15.html#jls-15.18.1) 规定拼接语义，允许不同实现；[JVMS 6.5](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-6.html#jvms-6.5.invokedynamic) 定义 invokedynamic，[StringConcatFactory API](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/invoke/StringConcatFactory.html) 说明链接方法。用非恒定方法参数 name + ":" + age，分别以 JDK8/25 编译，同样输入运行，再用 javap -c -v 比较真实产物；典型 StringBuilder vs invokedynamic。相同语义可有不同实现，不意味着规范改变；编译器、目标版本、选项与表达式均会影响产物。字节码不证明性能；需用 JMH 或业务压力测试控制同硬件、负载、预热、重复次数与指标，区分功能正确性与吞吐/延迟/资源结果。

本次结合仓库 solutions.md，重新检索 Oracle 语言变化表、JLS/JVMS HTML、Stream/Collectors/String/StringConcatFactory Javadoc 与 javac 文档；未直接核验所有 JEP 原文，未执行编译或性能实验，所有实验结果为预期。

## 首次补充验收题（已作答）

允许查阅官方文档，不考背诵编号。用自己的话回答以下三小问：
1. Record 首次预览和正式发布分别在哪个版本？查什么资料可确认？要判断 record 语法合法性、Class 文件 Record 属性、实际字节码分别查什么文档或用什么工具？JDK25 javac --release 11 与 --release 16 编译 Record 预期怎样？
2. Stream.toList 最低正式版本、可修改性及与 Collectors.toList 的契约区别是什么？查哪份文档的什么字段确认？写一行明确返回可修改 ArrayList 的收集代码。
3. 对同一非恒定拼接表达式，JDK8/25 javac 生成不同字节码是否说明语言语义必然变化？查什么规范确认拼接语义、用什么工具比较字节码？是否可以据此断言性能提升，为什么？

第5题错题随第一小问复核；理论验收待补充，实验单独保留待确认。

## 首次补充验收评审（2026-12-10）

形成性评分 8/10；保留选择题 7/8（87.5 分）及原思考题 14/30，不合并成绩。

| 考察项 | 得分 | 评价 |
| --- | ---: | --- |
| 官方资料核验 | 3.5/4 | 正确给出 Record 14 首次预览、16 正式，主动引用 Oracle 语言变化表及检索方法；正确区分 JLS、JVMS、javap，第5题错题复核通过。--release 11 是编译失败而非先编译成功再运行失败；--release 16 对简单示例成功，须使用支持该类文件及所需 API 的运行环境。 |
| API 契约 | 2/3 | 正确指出 Stream.toList 自16、Javadoc Since、不可修改，正确写出 ArrayList<String> collect = Stream.of("111","222","333").collect(Collectors.toCollection(ArrayList::new)); 但仍误认为 Collectors.toList 保证可修改。 |
| 规范与实现 | 2.5/3 | 正确理解字节码差异不必然意味着语言语义变化，JLS 查拼接语义、javap 观察字节码，性能须实测。需明确 JVMS 规定抽象机器及字节码约束而非具体编译器策略；javac 编译，javap 反汇编，不混淆。 |
| 合计 | 8/10 | 尚有一个核心 API 契约待确认。 |

用户主动提供 [Oracle Java 语言变化表](https://docs.oracle.com/en/java/javase/25/language/java-language-changes-summary.html) 并说明搜索 Record 的查证路径。确认独立定位资料能力进步。纠偏：JLS 规定语言规则，JVMS 规定 Class 格式与指令/运行约束，具体编译器在符合规范前提下选择生成策略；javac 编译源码，javap 反汇编 Class。JDK25 javac --release 11 编译 Record 预期失败；--release 16 编译产生 major 60，JDK11 无法加载该产物，而 JDK16/25 可运行课程简单示例。不要将编译失败与运行失败混淆。

本次直接核对 [Collectors Javadoc](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/util/stream/Collectors.html#toList())（不保证返回列表类型、可修改性、可序列化性或线程安全性）、[javac 文档](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javac.html)、[javap 文档](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javap.html)。未执行用户实验或编译/性能测试。前述其余结论沿用本节已核对资料。

### 最后一个补充验收点（已作答）

如果在当前 JDK 中实际观察到 Collectors.toList() 返回 ArrayList 且 add 成功，是否可以据此认为所有未来 JDK 的 Collectors.toList() 都必须返回可修改的 ArrayList？为什么？如果业务必须修改返回列表，应该选择什么写法？

回答明确 API 契约不保证具体类型与可修改性、实现观察不能代替规范，并选择显式 toCollection(ArrayList::new) 或复制到新 ArrayList 即可。无需重答已掌握内容。评审结果见下文。

## 最终补充验收评审（2026-12-10）

形成性评分 10/10，通过。保留选择题 7/8（87.5 分）、原思考题 14/30、首次补充验收 8/10，不合并成绩。

| 考察项 | 得分 | 评价 |
| --- | ---: | --- |
| API 契约与实际行为的区别 | 5/5 | 正确。用户依据 Oracle Javadoc 说明 Collectors.toList() 不保证返回列表的类型、可修改性、可序列化性或线程安全性，不能由当前返回 ArrayList 且 add 成功推断所有未来版本必须如此。 |
| 可修改集合的显式收集 | 5/5 | 正确。使用 stream.collect(Collectors.toCollection(ArrayList::new)) 明确选择可修改的 ArrayList。 |
| 合计 | 10/10 | 最终补充验收通过。 |

官方依据：[Collectors Javadoc（Java SE 25）](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/util/stream/Collectors.html#toList())；[toCollection](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/util/stream/Collectors.html#toCollection(java.util.function.Supplier))。本次依据此前已核对的课程资料及用户答案评审，未新增联网核验或代码实测。题目运行结果属于假设，不作为实验完成证据。

最终确认：实际实现行为不等于规范保证；Stream.toList 自16起保证不可修改，Collectors.toList 自8起不保证类型或可修改性，Collectors.toCollection(ArrayList::new) 自8起可显式收集至可修改的 ArrayList；Collectors.toUnmodifiableList 自10起返回不可修改列表且拒绝 null 元素。规范结论须对应目标版本，不能把现有规范视为未来永不变化的承诺。

第1.4节理论综合验收通过，可继续1.5；文档核验与代码实验的完整记录仍待确认，现代 JDK 实验可第02章补做。

## 验收清单
- [x] 选择题通过（7/8，87.5 分）。
- [x] JLS 与 JVMS 的边界及 Record 类文件属性（第5题错题复核通过）。
- [x] 三道思考题已提交并评审（14/30）。
- [x] 首次补充理论验收已评审（8/10）。
- [x] 最后补充验收通过（10/10）：Collectors.toList 类型及可修改性无保证。
- [ ] 文档核验与代码实验（现代 JDK 实验可第02章补做）。
- [x] 理论综合验收通过。
- [ ] 完整验收。

状态：理论综合验收通过；选择题7/8（87.5 分）、思考题14/30、首次补充8/10、最终补充10/10，第5题错题复核通过；实验及完整验收待确认。可继续1.5；第1.1–1.3节原状态不变。
