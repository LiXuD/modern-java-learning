# 官方资料及核验（2026-12-10）

| 来源 | 证据 |
| --- | --- |
| [JEP 11](https://openjdk.org/jeps/11)、[JEP 12](https://openjdk.org/jeps/12) | 机制入口，直接访问失败 |
| [JLS25 §1.5](https://docs.oracle.com/javase/specs/jls/se25/html/jls-1.html#jls-1.5)、[JVMS25 §1.5](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-1.html#jvms-1.5)、[JVMS25 §4.1](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.1) | 预览定义、65535与同版本加载条件（直接访问） |
| [Oracle Preview Features](https://docs.oracle.com/en/java/javase/25/language/preview-language-vm-features.html)、[javac](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javac.html)、[java](https://docs.oracle.com/en/java/javase/25/docs/specs/man/java.html) | 同版本工具、编译与运行选项 |
| [语言变化表25](https://docs.oracle.com/en/java/javase/25/language/java-language-changes-summary.html)、[按版本变化](https://docs.oracle.com/en/java/javase/25/language/java-language-changes-release.html)、[27语言变化](https://docs.oracle.com/en/java/javase/27/language/java-language-changes-release.html) | 359/384/395、430/459、507及后续预览 |
| [JLS25 primitive patterns 预览补充](https://docs.oracle.com/javase/specs/jls/se25/preview/specs/primitive-types-in-patterns-instanceof-switch-jls.html)、[Type Patterns](https://docs.oracle.com/en/java/javase/25/language/type-patterns.html) | JEP507 示例 |
| [JDK25 Preview List](https://docs.oracle.com/en/java/javase/25/docs/api/preview-list.html)、[StructuredTaskScope](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/util/concurrent/StructuredTaskScope.html)、[ScopedValue](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/ScopedValue.html) | 505/506 状态 |
| [JDK9 incubating HTTP](https://docs.oracle.com/javase/9/docs/api/jdk/incubator/http/package-summary.html)、[JDK11 HttpClient](https://docs.oracle.com/en/java/javase/11/docs/api/java.net.http/java/net/http/HttpClient.html) | 孵化转正式；110/321 |
| [JDK16 重大变化](https://docs.oracle.com/en/java/javase/25/migrate/significant-changes-jdk-16.html)、[Vector25 module](https://docs.oracle.com/en/java/javase/25/docs/api/jdk.incubator.vector/module-summary.html)、[Vector25 package](https://docs.oracle.com/en/java/javase/25/docs/api/jdk.incubator.vector/jdk/incubator/vector/package-summary.html) | 338/508、孵化API |
| [JDK24 重大变化](https://docs.oracle.com/en/java/javase/25/migrate/significant-changes-jdk-24.html)、[JDK25 重大变化](https://docs.oracle.com/en/java/javase/25/migrate/significant-changes-jdk-25.html)、[Compact Headers](https://docs.oracle.com/en/java/javase/25/gctuning/other-considerations.html) | 450/519、505/506/508 |
| [JDK27 重大变化](https://docs.oracle.com/en/java/javase/27/migrate/significant-changes-jdk-27-release.html) | 27 Structured Concurrency第七次、Vector第十二次 |
| [JDK23 Release Notes](https://www.oracle.com/java/technologies/javase/23-relnote-issues.html) | String Templates 撤回及官方理由（直接访问） |
| [JDK21 虚拟线程](https://docs.oracle.com/en/java/javase/21/core/virtual-threads.html)、[JDK21 重大变化](https://docs.oracle.com/en/java/javase/21/migrate/significant-changes-jdk-release.html)、[FFM19](https://docs.oracle.com/en/java/javase/19/core/foreign-function-and-memory-api.html)、[FFM22](https://docs.oracle.com/en/java/javase/22/core/foreign-function-and-memory-api.html) | 444、424、454 |
| [Deprecated](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/Deprecated.html)、[Deprecated List](https://docs.oracle.com/en/java/javase/25/docs/api/deprecated-list.html) | since、forRemoval |

核验说明：JEP11/12 原页直接访问失败；通过 Oracle 官方规范、语言变化、API、迁移指南和工具文档及21实测交叉核对。代表JEP编号由对应官方页面/已有索引核对，未逐条重新打开所有原始JEP。JDK23 release notes 确认撤回原因，不推断未来计划。JDK27状态依据对应官方迁移指南及语言变化表；未安装27。JDK21 Debian OpenJDK 21.0.12.1 实测 Template21、PermanentDemo、VectorDemo；25、24、跨版本与8基线实验未执行，结果为预期，未测试性能。仅助手环境实测，用户实验待确认。
