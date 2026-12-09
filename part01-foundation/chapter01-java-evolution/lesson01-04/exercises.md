# 课后测试

8 道选择题，每题 12.5 分，至少 7/8 正确达到 80 分门槛。

1. JEP 的主要职责是什么？
   - A. 统一规定所有 JVM 的内部布局
   - B. 描述、评估、推进与跟踪重要 JDK 变更
   - C. 发布企业商业授权
   - D. 替代所有 Java API 文档
2. JEP 与 JSR 的正确关系？
   - A. 每个 JEP 都必须有独立 JSR
   - B. 同一个流程
   - C. JEP 关注工程设计交付，JSR 关注规范制定，不一一对应
   - D. JSR 只涉及 HotSpot GC
3. Record 首次预览与正式版本？
   - A. 14 和 16
   - B. 14 和 17
   - C. 16 和 21
   - D. 14 和 14
4. 确认 Java 方法重载的选择规则，优先查什么？
   - A. HotSpot 源码
   - B. JLS
   - C. Oracle 授权 FAQ
   - D. GC 日志
5. 确认 Class 文件 Record 属性结构，优先查什么？
   - A. JCP 会员名单
   - B. Spring 文档
   - C. JLS
   - D. JVMS
6. Stream.toList() 的正式引入版本和契约？
   - A. 8，保证 ArrayList
   - B. 11，保证可修改
   - C. 16，返回不可修改 List
   - D. 17，保证深度不可变
7. 某 JEP 为 Closed/Delivered，能否仅此判断特性正式定型？
   - A. 不能，需核对交付的特性状态
   - B. 能，Delivered 等于 Permanent
   - C. 能，LTS 中一定都是正式特性
   - D. 能，JEP 编号就是正式版本
8. 相同非恒定字符串拼接源码，JDK8/现代 javac 典型字节码不同，说明什么？
   - A. Java 语言规范已经不兼容
   - B. JDK8 程序总是更慢
   - C. JVM 无需遵守规范
   - D. 规范语义相同，可以采用不同实现；用 javap 检查，性能另测

## 思考题
1. 同事认为 Record 在 JDK14 已正式发布，因此可在 JDK11 项目中使用 JDK25 编译器直接将 DTO 改为 record。请用 JEP、语言变化表、JLS/JVMS、API 和编译目标核验并纠正；给出至少两项实验验证。
2. JDK8 微服务升级 JDK25，同事准备将全部 collect(Collectors.toList()) 替换成 toList()。是否可无条件替换？查哪份官方资料，如何核对引入版本与返回契约，检查业务影响并测试？需要可修改列表时给出方案。
3. 同事说 Java 字符串 + 永远被编译为 StringBuilder，看到 JDK25 的 invokedynamic 就断言所有业务一定更快。区分 JEP、JLS、JVMS、Javadoc、javap、真实性能测试职责，设计不受常量折叠干扰的对照实验，解释能与不能得出的结论。

先结论，再理由、方案、边界。
