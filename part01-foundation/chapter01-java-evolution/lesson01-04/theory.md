# 1.4 JEP、JSR、JLS、JVMS — 完整讲义

## 1. 元数据与目标
P0；60–90 分钟；JDK 8–25；JEP 280（9）、359（14 预览）、384（15 再预览）、395（16 正式）。核对 2026-12-09。本节学习官方证据体系，不是独立新特性课程。目标：独立核对特性首次出现/正式版本、规范、API 契约、编译产物和实际行为；1.5 深入预览/孵化。

## 2. 官方文档体系

| 缩写 | 全称 | 职责 |
| --- | --- | --- |
| JEP | JDK Enhancement Proposal | OpenJDK 增强提案、工程设计与交付 |
| JCP | Java Community Process | 规范制定流程 |
| JSR | Java Specification Request | 规范请求与评审 |
| JLS | Java Language Specification | Java 源语言规则和语义 |
| JVMS | Java Virtual Machine Specification | 抽象 JVM、Class 格式、指令和执行约束 |
| API Specification | API 规范 | 类、接口、方法契约 |
| RI | Reference Implementation | 参考实现 |
| TCK | Technology Compatibility Kit | 规范兼容性测试 |

JEP 和 JSR 是不同但可协作的流程，非单向流水线，也不一一对应。Java SE 规范包含 JLS、JVMS、标准 API 等；具体 JDK 按相应规范实现；RI/TCK 不代替应用回归。

## 3. JEP：提案与技术演进

例如 261 模块系统（9）、286 var（10）、321 HTTP Client（11）、395 Record（16）、444 虚拟线程（21）、485 Gatherers（24）、506 Scoped Values（25）。JEP 可涉及语言、库、GC、工具、移除和工程流程；并非每个 API 或 Bug 修复都有独立 JEP。阅读 Owner、Type、Scope、Status、Release、Summary、Goals、Non-Goals、Motivation、Description、Alternatives、Risks and Assumptions、Relates to；并非每篇都具备全部字段。

简化状态示意（参考 OpenJDK 作者 JEP 2.0 流程设计草案，不是完整现行流程规范）：Draft/Posted → Submitted/Candidate → Targeted → Integrated/Complete → Closed/Delivered。提案可以推迟、撤回或拒绝；Targeted 不是交付保证，Delivered 不是 Permanent。JEP 的工程交付状态和特性成熟度是两个维度。

| 版本 | Record JEP | 状态 |
| --- | --- | --- |
| 14 | 359 | 首次预览 |
| 15 | 384 | 第二次预览 |
| 16 | 395 | 正式 |

JDK17 LTS 包含正式 Record，但不是首次正式版本。以 Oracle 官方语言变化汇总表交叉验证。

## 4. JCP/JSR

JCP 2.11 流程：提出 JSR、审核批准与专家组形成、草案与 RI、公开评审及批准投票、完成规范/RI/TCK、正式发布、维护。实际有迭代与维护分支。角色有 Specification Lead、Expert Group、Executive Committee。JSR 335 是 Lambda 语言与相关库请求；337 为 Java SE 8；396 为 Java SE 21；400 为 Java SE 25。后者属于平台级 JSR，400 最终发布页列 RI/TCK。JEP 关注动机、设计、工程，JSR 关注规范、评审与兼容性；GC 或编译器内部优化不必每项有独立 JSR。

## 5. JLS

JLS Chapter 4 类型值变量；5 转换；8 类/继承/构造器/Record；9 接口；12 执行/初始化；14 语句；15 表达式/重载/Lambda；17 线程锁与 JMM；18 类型推断。阅读对应 Java SE 版本。示例 OverloadDemo：print(Object)、print(String)，print(null) 选择 String（更具体的适用方法，JLS 15.12.2.5）；不是运行时猜测重载。输出 String。volatile、synchronized 的可见性等应查 JLS 17.4.5 happens-before，不能用单次实验或 CPU 缓存简化代替规范。

## 6. JVMS 与实现

Chapter 2 抽象 JVM 结构、运行时数据区、栈帧；4 Class 格式、常量池、属性；5 加载/链接/初始化；6 指令集。源码 → javac → Class → JVM：JLS 规定源语言，JVMS 规定 Class 及执行约束。JLS/JVMS 存在交叉语义，不是绝对的编译期/运行期划分。HotSpot 是具体 JVM 实现；实际对象布局、GC 算法、JIT 策略需查特定实现、配置及实测。规范不保证每种 JVM 采用相同内存布局或 GC。

## 7. API 文档：Stream.toList

读目标版本 API Specification：签名、Since、参数、返回值、异常、API Note、Implementation Requirements、Implementation Note、Deprecated。区分 Java SE、JDK 专属 API 与内部实现。Since 是相应元素的引入线索，并非完整预览历史或行为变化。核对目标版本、具体重载和发布说明。

JDK8: Stream.of("Java", "Spring").collect(Collectors.toList())；JDK16+: Stream.of("Java", "Spring").toList()。Stream.toList 自 16 正式提供，返回不可修改列表，add 抛 UnsupportedOperationException；Collectors.toList 不保证具体类型或可修改性。不能无条件替换。需要可修改集合用 collect(Collectors.toCollection(ArrayList::new))。不可修改不等于深度不可变。Modern 示例 --release 11 预期失败；详见实验。第12章深入。

## 8. 综合案例 Record

1. 查 JEP 359/384/395 与 Oracle 语言变化表，确认 14/15 预览、16 正式。
2. JDK8 普通 final 数据类需要字段、构造器、访问器及按需 equals/hashCode/toString；现代 record Device(String id, String name) {} 降低样板代码并具有数据载体语义。旧访问器 getId/getName 与 record id()/name() 不同，不保证兼容 JavaBean/ORM。
3. JLS 8.10：隐式 final、直接父类 java.lang.Record；组件对应 private final 字段和访问器；有规范定义的构造器、equals/hashCode/toString 等成员生成规则；可实现接口，不可显式 extends 其他类。浅层不可变，组件对象可变。
4. JVMS 4.7.30：Record 属性记录组件元数据。Record API 和 Class.isRecord() 验证反射能力。javac --release 16 后 javap -v 观察 major 60、java.lang.Record、Record 属性；--release 11 预期失败。
5. 用 LegacyDeviceDemo 和 DeviceRecordDemo 做对照，输出 D001、服务器、true；旧 true 是 equals 结果，现代 true 是 isRecord。不是完全相同的对象方法实验。

## 9. 综合案例字符串拼接

源码 name + ":" + age；JDK8 javac 典型生成 StringBuilder 构建、append、toString；JEP280（JDK9）使现代 javac 典型生成 invokedynamic 并借助 StringConcatFactory 链接。StringConcatFactory 自 9 提供；Oracle String 文档明确允许不同编译策略。JLS 15.18.1 规定拼接语言语义；JVMS 6.5 invokedynamic 与 5.4.3.6 规定指令和动态调用点解析；javap -c -v 检查真实产物。使用方法参数避免常量折叠；不能保证每个编译器、每种表达式和目标版本都生成相同指令。两者输出 Java:25。字节码不是最终机器码，更不能证明所有业务性能更好。使用实际 JDK8 与25 javac 分别编译对比；性能需要相同环境、预热、重复、指标和独立基准。第15章、37章深入。

## 10. 独立核验方法

| 问题 | 优先证据 |
| --- | --- |
| 为什么引入、目标、非目标 | JEP |
| 规范评审与 RI/TCK | JSR/JCP |
| 首次/正式/移除版本 | 关联 JEP、发布说明、语言变化表 |
| 源语言规则 | 对应版本 JLS |
| Class 文件、指令、链接 | 对应版本 JVMS |
| API 签名、Since、异常及返回契约 | 对应版本 API |
| 具体发行版的实现 | 源码、工具、实验 |
| 框架兼容性 | 对应版本框架官方支持矩阵、回归 |

把主张拆为版本、状态、语义、实现和生产边界；锁定目标版本/发行版、编译选项；交叉核对官方来源；设计最小复现实验；记录链接、章节锚点、日期、预期与实测及限制。JEP 不替代正式规范；博客、AI、单次实验、当前源码不能推翻规范。现代 javac --release 检查目标语言/API/字节码，但不保证第三方依赖和生产兼容。Preview 单独核对（1.5）。

## 11. 常见误区与验收
Delivered 不等于 Permanent；JEP 与 JSR 不一一对应；JLS 不是 HotSpot 源码；JVMS 不规定所有对象布局/GC；Since 不等于全部历史；toList 不能无条件替换；javap 不是性能测试。见 [实验](experiments.md)、[练习](exercises.md)、[答案](solutions.md)、[官方出处](references.md)。未实际编译运行，实验和用户作业待验收。
