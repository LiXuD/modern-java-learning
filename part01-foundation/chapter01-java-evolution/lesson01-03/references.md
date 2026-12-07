# 官方参考资料与核验记录（2026-12-07）

| 来源 | 核验用途 |
| --- | --- |
| [JEP 223](https://openjdk.org/jeps/223) / [Oracle JDK 9 What’s New](https://docs.oracle.com/javase/9/whatsnew/) / [Java 9 Runtime.Version](https://docs.oracle.com/javase/9/docs/api/java/lang/Runtime.Version.html) | JDK 9 版本字符串和 API |
| [JEP 322](https://openjdk.org/jeps/322) / [OpenJDK 作者页](https://cr.openjdk.org/~mr/jdk/jeps/322-time-based-release-versioning.html) | JDK 10 时间驱动编号、半年/季度原始模型 |
| [JEP 3](https://openjdk.org/jeps/3) / [OpenJDK 作者页](https://cr.openjdk.org/~mr/jdk/jeps/003-jdk-release-process.html) | RDP、RC 与主线稳定化 |
| [Java 25 Runtime.Version Javadoc](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/Runtime.Version.html) / [Java 10 API](https://docs.oracle.com/javase/10/docs/api/java/lang/Runtime.Version.html) | 四字段、版本比较与 Since |
| [Oracle Java SE Support Roadmap](https://www.oracle.com/java/technologies/java-se-support-roadmap.html) / [Licensing FAQ](https://www.oracle.com/java/technologies/javase/jdk-faqs.html) | LTS、商业支持、NFTC 计划 |
| [Oracle JDK 27 GA announcement](https://blogs.oracle.com/java/the-arrival-of-java-27) / [2026-09-15 发布公告及 28 EA](https://www.oracle.com/news/announcement/oracle-releases-java-27-and-strengthens-post-quantum-cryptography-support-2026-09-15/) | 确认 27 已 GA，28 EA |
| [JDK 28 EA](https://jdk.java.net/28/) / [JDK 28 项目](https://openjdk.org/projects/jdk/28/) | 实际 EA 构建与计划入口（未成功打开） |
| [Oracle JDK 25 consolidated release notes](https://www.oracle.com/java/technologies/javase/25all-relnotes.html) | 25 GA |
| [Oracle 安全更新节奏公告](https://blogs.oracle.com/java/transitioning-java-to-more-frequent-security-updates) | 2026 额外更新与 2027 计划 |
| [25.0.5](https://www.oracle.com/java/technologies/javase/25-0-5-relnotes.html) / [25.0.5.1](https://www.oracle.com/java/technologies/javase/25-0-5-1-relnotes.html) / [27.0.1.1](https://www.oracle.com/java/technologies/javase/27-0-1-1-relnotes.html) | 2026-10 常规更新与 11-17 安全补丁 |
| [November CSPU 公告](https://docs.oracle.com/en-us/iaas/releasenotes/java-management/jdk-cspu-november-2026.htm) | CSPU 名称与版本，搜索结果可见、直接访问失败 |
| [Java 8 发布日期](https://www.java.com/en/download/help/release_dates.html) / [Java 8 release changes](https://www.java.com/en/download/help/release_changes.html) | 历史 CPU/PSU |
| [Oracle Java SE Universal Subscription](https://www.oracle.com/java/technologies/javase-subscription-overview.html) | BPR/CSPU |
| [Amazon Corretto FAQ](https://aws.amazon.com/corretto/faqs/) | EOL 与更新/支持区分 |
| [Microsoft Build of OpenJDK support](https://learn.microsoft.com/en-us/java/openjdk/support) | 最早支持截止及 Java 8 |
| [Temurin support](https://adoptium.net/support/) | 社区维护及商业支持入口 |
| [Ops.java releases](https://ops.java/releases/) | 版本与补丁日期速查 |

核验范围：Oracle 路线图直接打开的缓存为 2026-08-04 版，结合近期 Oracle 官方索引、FAQ、27 GA 和实际发布说明交叉确认。2026-11-24 安全更新公告的新内容在搜索索引可见，直接打开仍为 7 月版；额外 11 月 CSPU 由 25.0.5.1/27.0.1.1 官方发布说明确认。OpenJDK 223/322、jdk.java.net/28、项目页直接访问失败，分别以 Oracle JDK 9 文档、OpenJDK 作者页、Oracle 27 发布公告交叉验证；未核对实际 28 EA 构建编号。Temurin 支持页直接打开失败，使用官方搜索摘要核对定位，不列具体 EOL。Corretto 表以官方可读页面为准，后续政策可能变化。2027/2028 及未来支持期限属于计划或供应商政策，非已发生事实。源码和命令本次未实测，输出为预期。
