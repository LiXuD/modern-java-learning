# 1.5 预览与孵化机制 — 完整讲义

## 1. 元数据与目标
P0；60–90 分钟；JDK8–27，主要实验 JDK25，历史实验 JDK21；2026-12-10 核对。JEP11（孵化模块）、JEP12（预览机制，从12起应用）；代表 JEP359/384/395、430/459、507、508、505、506、450/519。目标：区分发布状态、提案交付与特性成熟度；解释预览/孵化/实验启用方式、字节码兼容、撤回风险及生产管理。实验实测范围见 experiments.md。

## 2. 背景
半年功能发布（1.3）需要兼顾长期兼容性。先提供尚未定型特性供开发者反馈，再决定正式、迭代或撤回；不能保证进入正式版，也无固定预览次数。并非每项特性必经 Preview/Incubator/Experimental。GA/LTS 是版本发布/支持属性，Delivered 是 JEP 交付状态，Permanent/Preview 是特性状态，三者独立。

| 状态 | 含义 | 典型条件及边界 |
| --- | --- | --- |
| Permanent | 正式特性 | 遵循相应规范和兼容政策，并非永不废弃 |
| Preview | 完整规范与实现，但尚未永久定型 | 显式启用同功能版本预览，可改变或撤回 |
| Incubator | 尚未定型的非标准 API/工具 | 孵化模块解析，通常 jdk.incubator.*；不承诺稳定 API |
| Experimental | 实验性实现/功能 | 依具体 JEP、VM、发行版启用，非统一机制 |
| Deprecated | 不推荐继续使用 | 仍可能存在，forRemoval 表明移除意图而非具体日期 |
| Removed | 目标版本中已移除 | 需替代或改造 |

## 3. Preview
JEP12；JLS/JVMS §1.5。预览不是只完成一半的功能，也不意味着必然质量差；它可能是语言、VM 或 API 特性，完整实现且尚未永久承诺。JDK25 LTS 包含 JEP507 基本类型模式第三次预览、JEP505 Structured Concurrency 第五次预览；Scoped Values（506）已正式。包名 java.* 不代表每个 API 都定型。Record 14/15 预览（359/384）、16 正式（395），17 LTS 不是首次正式版。

JDK8 检查 int 能否无损转 byte：value >= Byte.MIN_VALUE && value <= Byte.MAX_VALUE 后强转。JDK25 第三次预览可用 value instanceof byte result 表达精确转换与绑定。两种示例见 examples/LegacyRangeCheck.java 及 preview-lab/jdk25/lesson01-05/PrimitivePatternDemo.java。例值100与128，分别匹配与不匹配；这是可读性示例，非性能结论。详细语义见 JLS25 预览补充规范。

编译：使用 JDK25 javac --release 25 --enable-preview；运行同功能版本 java --enable-preview。-Xlint:preview 提供警告详情。也可按工具规则用 -source 25。JDK25 javac 不能通过 --release 21 --enable-preview 恢复 JDK21 预览语法；旧预览需对应 JDK 工具链。构建、测试、运行端参数需一致；无需为只使用正式特性的普通代码开启预览。

## 4. 字节码底层规则
JVMS §4.1 自 Java12 起，major>=56 的 minor 只能为0或65535。普通 JDK21 class 65.0，预览依赖 65.65535；JDK25 分别69.0、69.65535。依赖版本N的预览字节码只能由同功能版本 JVM 且启用预览加载。更高 JVM 即使 --enable-preview 也拒绝旧预览 class；即使后来特性正式定型也要使用目标版本重新编译，必要时改源码。普通字节码版本兼容不等于 API、依赖与应用兼容。仅添加编译开关并不必然把未使用预览的普通 class 标为65535；依据实际依赖标记（规范亦有特定预览 API 使用规则）。使用 javap -v 检查。

| Class 版本 | JDK21 | JDK25 |
| --- | --- | --- |
| 65.0 | 字节码版本支持 | 字节码版本支持 |
| 65.65535 | 启用预览才支持 | 不支持 |
| 69.0 | 不支持 | 字节码版本支持 |
| 69.65535 | 不支持 | 启用预览才支持 |

## 5. Incubator
JEP11 孵化模块，自 JDK9 模块体系应用。非标准、尚未定型的 API/工具，通常 jdk.incubator.* 模块，不属于正式 Java SE API。早期 HTTP Client：JDK9/10 jdk.incubator.http（110），JDK11 java.net.http（321）正式；包名与签名可能变化。Vector API 16 首次孵化（338），25 第十次（508），27 第十二次；并不因孵化次数多就保证即将正式。
JDK8 普通循环逐元素加法；VectorDemo 以 IntVector.SPECIES_128、fromArray/add/intoArray 对四个整数相加（11,22,33,44），真实长数组需处理边界和平台。编译/运行 classpath 应用使用 --add-modules jdk.incubator.vector；命名模块可 requires 相应模块。孵化本身不要求 --enable-preview 或预览 minor 65535；若同时依赖预览特性则另加所需参数。缺模块可能在编译或加载时失败。不要把 SIMD 能力等同于保证性能提升。实验文件按版本隔离；21 向量例已实测，25 版本示例未执行。

## 6. Experimental
HotSpot 实验性技术可能使用 -XX:+UnlockExperimentalVMOptions，再启用具体实验参数；并非所有 JVM/实验技术统一使用该开关。ZGC（333，11实验；377，15产品）；Compact Object Headers（450，24实验；519，25产品）。JDK24: java -XX:+UnlockExperimentalVMOptions -XX:+UseCompactObjectHeaders -version；25: java -XX:+UseCompactObjectHeaders -version；产品化并不等于默认启用，也不等于成为 Java SE 语言/API 特性。具体参数适用性取决于 JVM、版本与平台，实验未执行。

## 7. Deprecated、Removed
@Deprecated（8已有），9 增加 since、forRemoval。forRemoval=true 是未来移除意图而非确切日期，不会自动删方法；目标版本 Deprecated List、发布说明/迁移指南及替代 API 逐项检查。Preview 撤回与已正式 API 的废弃/移除流程不同。

## 8. String Templates：撤回案例
8 普通拼接 "Hello, " + name + "!"；21/22 String Templates 预览（430/459），示例 STR."Hello, \{name}!"。原目标包含插值与模板处理器支持。Oracle JDK23 release notes 明确：收到反馈并讨论后，当时设计不合适，未形成更好设计共识，暂时撤回，23 不包含；25 同样不支持旧语法。不是断言性能差、漏洞或永久放弃所有模板方案。21 预览 class 不能运行于25，源码也不能按旧语法编译；改为正式拼接/格式化（formatted 自15），SQL 应参数化。历史实验只能隔离运行对应 JDK，不把已过维护期的旧版本部署生产。模板21在教学环境已实测，不代表所有旧版本可用。

## 9. 演进对比
| 技术 | 早期 | 后续 |
| --- | --- | --- |
| Record | 14/15 预览 | 16 正式 |
| Virtual Threads | 19/20 预览（425/436） | 21 正式（444） |
| FFM | 17/18 合并 API 孵化；此前有 Foreign-Memory Access 等 | 19–21 预览（424/434/442），22 正式（454） |
| Scoped Values | 20 孵化（429），21–24 预览 | 25 正式（506） |
| Structured Concurrency | 19/20 孵化，21 起预览 | 25 第五次，27 第七次预览 |
| Primitive patterns | 23 首次预览 | 25 第三次，27 第五次预览 |
| Vector API | 16 首次孵化 | 25 第十次，27 第十二次孵化 |
| String Templates | 21/22 预览 | 23 撤回旧设计，25/27 不含旧语法 |

截至2026-12-10，以上为对应已发布版本状态；不预测未来正式版本。用目标版语言变化表、Preview List、Javadoc、JEP 交叉查证。Since 不等于成熟度。

## 10. 企业生产策略
建议默认只采用正式特性并按业务验证；不是声称 Java 禁止预览生产使用。例：JDK8 微服务升级25，虚拟线程和 Scoped Values 可评估正式方案，StructuredTaskScope 仍为预览、Vector API 孵化，默认仅试验。审批例外需明确收益、风险、负责人、迁移/替代方案、退出条件、补丁与升级责任、可监控及回滚。隔离 preview-lab/jdkNN，不让根构建全局开启预览，不把预览类或 API 类型暴露给普通公共依赖。CI 钉住对应功能版本工具链和更新策略，分别检查 javac、测试 JVM、运行容器参数与模块；镜像重建、灰度、实际版本确认。未来升级检查源码变化、重新编译所有受影响模块和依赖、测试及回滚；不能为规避迁移永久冻结安全补丁。扫描 javap -v 或 class 头部标记可发现预览依赖（含第三方 jar 中 class，注意多版本 jar）；不能单凭 minor0 排除孵化或实验性配置。正式、预览、孵化分别维护清单。独立实验对比 JDK8 传统方案，不将字节码差异推断为性能提升（1.4）。

## 11. 常见误区及验收
LTS/GA 不意味着全部特性正式；Delivered 不等于 Permanent；开启编译预览不自动配置运行时；新 JVM 不能加载旧预览 class；--add-modules 与 --enable-preview 不同；实验性 JVM 参数不等于语言预览；孵化不保证最终正式；废弃不等于移除。见 [实验](experiments.md)、[练习](exercises.md)、[答案](solutions.md)、[官方资料](references.md)。用户理论及实验待验收，教学环境的21实测不能替代用户实验。
