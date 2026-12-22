# JDK 版本覆盖索引 V1.0

更新：2026-11-26。对照 [课程总纲](00-course-outline.md)，覆盖 JDK 9～27 代表性知识点，JDK 8 为基线。不是完整发行说明；每节再核对正式/预览/移除状态。LTS 主线为 8、11、17、21、25，非 LTS 版本用于追踪演进。

| JDK | 代表性变化 | 课程章节 | 官方资料入口 |
| --- | --- | --- | --- |
| 8 | Lambda、Stream、Optional、CompletableFuture；传统 JRE 镜像 | 1–3、24 | [JDK 8](https://docs.oracle.com/javase/8/docs/) |
| 9 | JEP 247 `--release`、JEP 223 新版本字符串、Runtime.Version、JPMS、模块化运行时、jlink、集合工厂、Stream/Optional、Flow、VarHandle、JShell、Compact Strings、G1 默认（通常）、统一日志；移除 rt.jar/tools.jar 和扩展机制 | 1.1、1.3、2.5、4、11–13、15、19–22、25、31、34、42 | [JDK 9 项目](https://openjdk.org/projects/jdk/9/) |
| 10 | JEP 322 时间驱动版本编号、Runtime.Version 新访问器、var、集合 copyOf、AppCDS、Reader.transferTo | 1.3、4、11、16、33 | [JDK 10 项目](https://openjdk.org/projects/jdk/10/) |
| 11 | HTTP Client、String/Files API、JFR 开源、TLS 1.3、ZGC 实验、移除 Java EE/CORBA 模块；Oracle 不再单独分发该版本 JRE | 1.1、15–17、32、36、39–42 | [JDK 11 项目](https://openjdk.org/projects/jdk/11/) |
| 12 | Collectors.teeing、String.indent/transform、Files.mismatch、InputStream.skipNBytes、CompletableFuture 异常处理、默认 CDS 归档；Switch 首次预览 | 5、12、15、16、25、33 | [JDK 12 项目](https://openjdk.org/projects/jdk/12/) |
| 13 | Dynamic CDS、Text Blocks 首次预览 | 6、33 | [JDK 13 项目](https://openjdk.org/projects/jdk/13/) |
| 14 | Switch 表达式正式、Helpful NPE、JFR Streaming、CMS 移除；Record 与 instanceof 模式首次预览 | 5、7、9、19、31、36 | [JDK 14 项目](https://openjdk.org/projects/jdk/14/) |
| 15 | Text Blocks 正式、ZGC/Shenandoah 产品特性、Hidden Classes、Nashorn 移除、偏向锁默认禁用；密封类首次预览 | 6、8、30、32、39、42 | [JDK 15 项目](https://openjdk.org/projects/jdk/15/) |
| 16 | Record、instanceof 模式正式、Stream.toList、mapMulti、jpackage | 7、9、12、22 | [JDK 16 项目](https://openjdk.org/projects/jdk/16/) |
| 17 | 密封类正式、强封装、RandomGenerator、HexFormat、Security Manager 废弃待移除 | 8、18、21、40 | [JDK 17 项目](https://openjdk.org/projects/jdk/17/) |
| 18 | UTF-8 默认字符集、Simple Web Server、核心反射重构、Finalization 废弃待移除 | 16、19、21、42 | [JDK 18 项目](https://openjdk.org/projects/jdk/18/) |
| 19 | 虚拟线程首次预览、结构化并发首次孵化、Future 新方法及 ExecutorService.close | 25、26、28 | [JDK 19 项目](https://openjdk.org/projects/jdk/19/) |
| 20 | 虚拟线程第二次预览、Scoped Values 首次孵化 | 26、27 | [JDK 20 项目](https://openjdk.org/projects/jdk/20/) |
| 21 | 虚拟线程、Record Patterns、Switch 模式匹配、Sequenced Collections、分代 ZGC；Scoped Values 与结构化并发首次预览 | 9、11、26–28、32 | [JDK 21 项目](https://openjdk.org/projects/jdk/21/) |
| 22 | FFM 正式、未命名变量与模式、多文件源码启动、Gatherers 首次预览；String Templates 第二次预览 | 9、14、22、38 | [JDK 22 项目](https://openjdk.org/projects/jdk/22/) |
| 23 | 分代 ZGC 默认、基本类型模式匹配首次预览、Unsafe 内存访问方法废弃待移除；String Templates 不再提供 | 6、10、32、40 | [JDK 23 项目](https://openjdk.org/projects/jdk/23/) |
| 24 | Gatherers/Class-File API 正式、synchronized 相关 pinning 改进、AOT、Security Manager 永久禁用、非分代 ZGC 移除；紧凑对象头实验 | 14、26、30、32、33、39、40 | [JDK 24 项目](https://openjdk.org/projects/jdk/24/) |
| 25 | Scoped Values、模块导入、精简源文件与实例 main、灵活构造器正式；JFR/AOT、紧凑对象头产品特性、分代 Shenandoah；Stable Values 首次预览 | 10、27、30、32、33、36、45 | [JDK 25 项目](https://openjdk.org/projects/jdk/25/) |
| 26 | HTTP/3、Lazy Constants（Stable Values 改名后第二次预览）、G1 优化、Applet API 移除、final 字段深反射修改警告 | 17、40、45 | [JDK 26 项目](https://openjdk.org/projects/jdk/26/) |
| 27 | G1 默认范围扩大、默认紧凑对象头、后量子 TLS、JFR 脱敏；前沿预览仍需按对应版本实验 | 30、31、40、45 | [JDK 27 项目](https://openjdk.org/projects/jdk/27/) |

## 核验入口
- [Java 25 语言变化](https://docs.oracle.com/en/java/javase/25/language/java-language-changes-release.html)
- [JDK 25 迁移指南](https://docs.oracle.com/en/java/javase/25/migrate/index.html)
- [JDK 26 重大变化](https://docs.oracle.com/en/java/javase/26/migrate/significant-changes-jdk-26-release.html)
- [JDK 27 重大变化](https://docs.oracle.com/en/java/javase/27/migrate/significant-changes-jdk-27-release.html)
- [JEP 索引](03-jep-index.md)、[API 变更索引](04-api-change-index.md)

核验范围：本次访问 Oracle 语言变化、迁移指南和 25/26/27 重大变化；OpenJDK 项目页面直接访问 403。其他历史项目链接为查证入口，尚未逐个访问。发行版具体支持周期另见 Oracle 或对应发行商政策。每次课程更新相关行，不以版本主号代替特性状态。

## 发行版授权补充（1.2，2026-11-27）
授权属于发行产品及更新政策，不是 JDK 语言/API 变更。Oracle JDK 8 自 2019-04-16 的更新转 OTN；17.0.13 起 OTN；21.0.13（2026-10-20）起 OTN；25 NFTC 更新计划至 2028-09。其他 OpenJDK 发行版按自身许可证。参见 [1.2 讲义](../part01-foundation/chapter01-java-evolution/lesson01-02/README.md)、[Oracle 21.0.13](https://www.oracle.com/java/technologies/javase/21-0-13-relnotes.html)。

## 发布节奏与支持补充（1.3，2026-12-07）
27 于 2026-09-15 GA；25 为最新 Oracle LTS，28 为 EA、29 计划于 2027-09 成为下一 LTS。Oracle 2026 年 8-18、11-17 额外安全更新，25.0.5.1 和 27.0.1.1 于 11-17 发布；2027 更多月度更新为计划。功能发布与补丁发布独立，发行商支持期限与免费授权期限独立。参见 [1.3 讲义](../part01-foundation/chapter01-java-evolution/lesson01-03/README.md)、[Oracle 更新公告](https://blogs.oracle.com/java/transitioning-java-to-more-frequent-security-updates)。

## 官方证据核验补充（1.4，2026-12-09）
Record 14/15预览、16正式；Stream.toList 自16正式提供且不可修改；JEP280（9）改变拼接策略，不改变语言语义。参见 [1.4](../part01-foundation/chapter01-java-evolution/lesson01-04/README.md)、[官方语言变化表](https://docs.oracle.com/en/java/javase/25/language/java-language-changes-summary.html)。实验未实测。

## 特性成熟度补充（1.5，2026-12-10）
JDK9孵化模块、12预览机制；21/22 String Templates预览、23撤回；25 Structured Concurrency第五次预览、Primitive patterns第三次预览、Vector第十次孵化；27分别第七次、第五次、第十二次。JDK24紧凑对象头实验，25产品特性。参见 [1.5](../part01-foundation/chapter01-java-evolution/lesson01-05/README.md)、[27重大变化](https://docs.oracle.com/en/java/javase/27/migrate/significant-changes-jdk-27-release.html)、[25语言变化表](https://docs.oracle.com/en/java/javase/25/language/java-language-changes-summary.html)。

## 发行版选型与生命周期补充（1.6，2026-12-11）
六家发行商路线图按不同指标比较，见 [1.6](../part01-foundation/chapter01-java-evolution/lesson01-06/theory.md)。近期 [Temurin官方支持索引](https://adoptium.net/support/) 给出至少8至2032-12、11至2032-01、17至2029-01、21至2031-09、25至2033-09；旧缓存数据不同，详见references。Corretto EOL、Oracle/Azul/Liberica商业支持、Microsoft最早支持日期不能等同。Oracle21.0.13已OTN、25 NFTC计划至2028-09，继续核验具体包及合同。本节非语言/API变化，不新增JEP/API条目。

## 多版本环境补充（2.1，2026-12-14）
8/11/17/21/25/27普通默认Class major为52/55/61/65/69/71；实际release和预览例外另见2.5/2.6。Temurin11/17/21/25/27优先ARM64；Apple Silicon缺8建议原生Zulu8（Temurin8 cask Intel需Rosetta），已有可用8保留。近期官方公告更新系列8u514/11.0.33.1/17.0.21.1/21.0.13.1/25.0.5.1/27.0.1.1，实际安装前重新核对。见 [2.1](../part01-foundation/chapter02-multi-jdk-environment/lesson02-01/README.md)。无新增JEP/API条目。

2026-12-14：JDK24 JEP493允许构建时选择无JMOD链接能力，Temurin24起启用，25默认省略jmods，详见[2.1讲义](../part01-foundation/chapter02-multi-jdk-environment/lesson02-01/theory.md)。

## 环境选择补充（2.2，2026-12-14）
JAVA_HOME/PATH/jenv属于Shell及工具配置，不是JDK版本特性；8内嵌JRE与现代java.home结构见2.1实测。0.5.5 export在zsh precmd刷新，脚本不能依赖提示符，明确工具链并实际验证。见[2.2](../part01-foundation/chapter02-multi-jdk-environment/lesson02-02/README.md)。无新增JEP/API条目（99/54保持）。

## IDE多SDK补充（2.3，2026-12-16）
IDEA2025.2已提供Java25支持，具体build及历史preview支持需核验；Project/Module SDK、language、target、Run JRE、Importer/Runner与Terminal相互区分。普通8/21/25目标52/65/69，IDE构建JDK与实际javac可能不同；本机 IDEA 2026.1 与近期启动 JBR 25.0.2 已核对，IDE 实操待验证。Maven 3.9.15 在 8/21/25 下编译修订示例均得 52.0。见[2.3](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/README.md)。无新增JEP/API（99/54保持）。

2026-12-17：2.3 补充 Java 9 的 JEP 247 与集合工厂 JEP 269。[本机对照](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#api-check)复现 Class 52.0 调用 Java 9 API 在 8 上失败。JEP 索引 100 条，API 索引仍为 54 条。

## 工具链和交叉编译（2.4–2.5，2026-12-18）
[2.4](../part01-foundation/chapter02-multi-jdk-environment/lesson02-04/assessment.md) 用 Maven JVM 25、编译器 21、目标 8 和真实 Java 8 分别取证。[2.5](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md) 验证 JDK 9 正式交付的 `--release`，用 21 和 25 编译，核对 Java 8 与 9 的 flip 返回类型差异。JEP 索引仍为 100 条，API 索引新增 1 条至 55 条。

## Class 文件版本（2.6，2026-12-22）
[2.6 文件头与运行对照](../part01-foundation/chapter02-multi-jdk-environment/lesson02-06/theory.md#header)覆盖 8、11、17、21、25 普通目标的 52.0、55.0、61.0、65.0、69.0。JDK 9 正式支持多版本 JAR。Java 12 起 major ≥ 56 的 minor 65535 标记对应版本的预览依赖。实测范围见[记录](../part01-foundation/chapter02-multi-jdk-environment/lesson02-06/assessment.md)。
