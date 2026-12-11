# 官方资料与核验说明（2026-12-11）

| 主题 | 官方资料 |
| --- | --- |
| Oracle 授权 | [许可FAQ](https://www.oracle.com/java/technologies/javase/jdk-faqs.html)、[21.0.13发布说明](https://www.oracle.com/java/technologies/javase/21-0-13-relnotes.html)、[NFTC](https://www.oracle.com/downloads/licenses/no-fee-license.html)、[OTN](https://www.oracle.com/downloads/licenses/javase-license1.html)、[支持路线图](https://www.oracle.com/java/technologies/java-se-support-roadmap.html) |
| Temurin | [Support](https://adoptium.net/support/)、[中文支持页](https://adoptium.net/zh-CN/support)、[FAQ](https://adoptium.net/docs/faq)、[Secure Software](https://adoptium.net/docs/secure-software)、[What We Do](https://adoptium.net/what-we-do) |
| Corretto | [FAQ及支持日历](https://aws.amazon.com/corretto/faqs/)、[文档](https://docs.aws.amazon.com/corretto/) |
| Azul | [支持路线图](https://www.azul.com/products/azul-support-roadmap/)、[CA/SA安装说明](https://docs.azul.com/core/install/)、[许可清单](https://docs.azul.com/core/tpl)、[2026-11 Zulu21许可示例](https://docs.azul.com/core/tpls/november-2026/zulu21_jdk_tpl.html)、[平台](https://docs.azul.com/core/supported-platforms.html) |
| Liberica | [产品](https://bell-sw.com/libericajdk/)、[支持](https://bell-sw.com/support/)、[EULA](https://bell-sw.com/liberica_eula/)、[具体25.0.5.1 EULA](https://docs.bell-sw.com/liberica-jdk/25.0.5.1b5/legal/eula/)、[平台](https://bell-sw.com/pages/supported-configurations/) |
| Microsoft | [支持路线图与授权](https://learn.microsoft.com/en-us/java/openjdk/support)、[源码许可](https://github.com/microsoft/openjdk-jdk/blob/main/LICENSE)、[下载](https://learn.microsoft.com/en-us/java/openjdk/download) |
| GPL/CPE | [GPLv2](https://www.gnu.org/licenses/old-licenses/gpl-2.0.html)、[GPLv2 FAQ](https://www.gnu.org/licenses/old-licenses/gpl-2.0-faq.html)、[OpenJDK GPL+CPE](https://openjdk.org/legal/gplv2+ce.html)（沿用1.2已核验依据，非本次逐条重开） |
| 技术工具 | [System属性](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/System.html)、[javac](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javac.html)、[javap](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javap.html)、[迁移指南](https://docs.oracle.com/en/java/javase/25/migrate/index.html) |

本次核验六家官方页面及近期官方搜索索引。部分直接打开内容为较旧缓存，尤其Temurin英文支持页旧数据（25至少2031-09等）与包含2026-11最新构建的近期索引（25至少2033-09，21 2031-09，17 2029-01，11 2032-01，8 2032-12）不同，采用近期官方索引并用多语言官方索引交叉佐证；具体更新日期及现行条款使用前重新打开核对。Oracle直接打开的旧路线图仍称21授权转换为计划，以较新的21.0.13发布说明及FAQ确认已经实施。Azul、Liberica商业期限不是免费更新期限；未获取具体客户合同、实际报价或逐一验证每个OS/CPU组合。GPL/CPE条款沿用此前课程依据，本节不新增逐项法律审计；商业分发需法务。没有读取PDF作为证据。没有新增功能JEP或API条目；本节关注供应商与生命周期。
助手仅在Debian OpenJDK21.0.12.1临时环境对DistributionProbe.java进行release8编译、运行、javap验证，其他版本及发行版、实际安装包许可/签名、性能、业务回归、用户实验待做。
