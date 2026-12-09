# 参考答案
选择题：1 B，2 C，3 A，4 B，5 D，6 C，7 A，8 D。
解析：JEP 是工程提案；与 JSR 不一一对应；Record 14 预览/16 正式；JLS 管语言，JVMS 管 Class 格式与指令；Stream.toList 自 16 且不可修改；Delivered 不等于 Permanent；编译差异不能证明规范变化或性能。

## 思考题参考
1. 错误：359/384/395 分别 14/15/16，Oracle 语言变化表确认。目标 JDK11 不支持 record，JDK25 编译器 --release 11 仍预期失败；JLS 8.10 核对语言规则与浅层不可变，JVMS 4.7.30 查 Record 属性，Record/Class.isRecord API 核对反射。--release 16 编译/运行，javap -v 检查 major 60 与属性；--release 11 对照失败。仍部署11则保留普通 DTO，待平台与框架（序列化、ORM等）回归后迁移。
2. 不能。Stream.toList Javadoc Since 16、不可修改，add/remove 等抛 UOE；Collectors.toList 不保证可修改性/类型，不能把某实现经验当契约。检查后续修改、类型转换、序列化等；需要可修改集合显式 collect(Collectors.toCollection(ArrayList::new))。目标仍8/11则不能用新 API；做编译检查和功能回归、明确修改测试。不可修改不等于深不可变。
3. JEP280 解释编译策略；JLS 15.18.1 定义语义；JVMS 6.5/5.4.3.6 定义 invokedynamic 与链接；StringConcatFactory Javadoc 解释 API；用方法参数非恒定表达式分别以 JDK8/25 编译运行并 javap -c -v，观察典型 StringBuilder 与 invokedynamic。记录实际版本及选项，不保证所有编译器/目标/常量表达式相同。字节码不是机器码，不证明速度；JMH 或业务基准需同环境、预热、重复、指标，未经实测不称性能提升。
