# 官方参考资料与核验记录（2026-12-09）

| 来源 | 用途 |
| --- | --- |
| [JEP Index](https://openjdk.org/jeps/0)、[JEP 1](https://openjdk.org/jeps/1) | 入口；直接访问失败 |
| [OpenJDK 作者 JEP 2.0 流程设计草案](https://cr.openjdk.org/~mr/jep/jep-2.0.html) | 状态示例，不作为完整现行流程唯一依据 |
| [JCP 2.11](https://jcp.org/en/procedures/jcp2) | 规范流程 |
| [JSR335](https://jcp.org/aboutJava/communityprocess/final/jsr335/index.html)、[JSR337](https://jcp.org/en/jsr/detail?id=337) | Lambda 与 SE8；337 由335最终发布页交叉确认 |
| [JSR396](https://jcp.org/en/jsr/detail?id=396)、[JSR400](https://jcp.org/en/jsr/detail?id=400)、[400 Final Release](https://jcp.org/aboutJava/communityprocess/final/jsr400/index.html) | SE21/25 与 RI/TCK |
| [JLS25](https://docs.oracle.com/javase/specs/jls/se25/html/index.html)、[8.10](https://docs.oracle.com/javase/specs/jls/se25/html/jls-8.html#jls-8.10)、[15.12.2.5](https://docs.oracle.com/javase/specs/jls/se25/html/jls-15.html#jls-15.12.2.5)、[15.18.1](https://docs.oracle.com/javase/specs/jls/se25/html/jls-15.html#jls-15.18.1)、[17.4.5](https://docs.oracle.com/javase/specs/jls/se25/html/jls-17.html#jls-17.4.5) | 语言规则 |
| [JVMS25](https://docs.oracle.com/javase/specs/jvms/se25/html/)、[4.7.30](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.7.30)、[5.4.3.6](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-5.html#jvms-5.4.3.6)、[6.5 invokedynamic](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-6.html#jvms-6.5.invokedynamic) | Class 属性、指令与链接 |
| [JEP359](https://openjdk.org/jeps/359)、[384](https://openjdk.org/jeps/384)、[395](https://openjdk.org/jeps/395)、[语言变化汇总](https://docs.oracle.com/en/java/javase/25/language/java-language-changes-summary.html)、[JLS16 Record](https://docs.oracle.com/javase/specs/jls/se16/html/jls-8.html#jls-8.10) | Record 14/15/16 |
| [Stream API](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/util/stream/Stream.html)、[Collectors API](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/util/stream/Collectors.html)、[新 API 列表](https://docs.oracle.com/en/java/javase/25/docs/api/new-list.html) | toList Since、契约 |
| [Record API](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/Record.html) | Record 基类 |
| [JEP280](https://openjdk.org/jeps/280)、[JDK9 StringConcatFactory](https://docs.oracle.com/javase/9/docs/api/java/lang/invoke/StringConcatFactory.html)、[String API](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/String.html) | 拼接策略 |
| [javac](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javac.html)、[javap](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javap.html) | 编译及反汇编 |

JCP、Oracle HTML 规范章节、语言变化表、API 和工具文档可访问页面/搜索结果交叉核对。OpenJDK JEP 0/1/395/280 与相关 JBS 页面直接访问失败；Record 版本和 JEP 编号由 Oracle 官方语言变化表确认，280 由 JDK9 StringConcatFactory、String API、OpenJDK 作者源码历史（https://cr.openjdk.org/~apetushkov/aarch32jdk9.0.4%2B12/langtools/src/jdk.compiler/share/classes/com/sun/tools/javac/code/Symtab.java.lhs.html）交叉佐证。JEP 流程图是简化示意，作者页为设计草案。其他代表 JEP 为既有索引示例，未逐条重新核验。未编译运行，输出为预期，未做性能测试。
