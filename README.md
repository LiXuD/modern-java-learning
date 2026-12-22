# Modern Java Learning

《Java 8 到 Java 25：现代 Java 开发进阶》，扩展关注 JDK 26、27 及后续版本。

面向长期使用 JDK 8 的 Java 开发者。以 JDK 25 LTS 为主要学习环境、JDK 8 为对照基线，按照技术专题和 LTS 演进路线学习。

## 已归档的课程管理资料

- [完整课程大纲（12 篇、48 章）](docs/00-course-outline.md)
- [仓库组织、目录与维护约定](docs/00-repository-guide.md)
- [学习进度与下一节](docs/01-learning-progress.md)
- [教学规范与官方资料](docs/06-course-standards.md)
- [协作与跨会话恢复规则](AGENTS.md)
- [修订记录](docs/CHANGELOG.md)

- [JDK 版本覆盖索引](docs/02-version-feature-index.md)
- [JEP 索引](docs/03-jep-index.md)
- [API 变更索引](docs/04-api-change-index.md)
- [企业项目迁移检查清单](docs/05-migration-checklist.md)

## 已归档课程讲义

- [第 1.1 节 Java SE、JDK、JRE、JVM 的关系](part01-foundation/chapter01-java-evolution/lesson01-01/README.md)

- [第 1.2 节 Oracle JDK 与 OpenJDK](part01-foundation/chapter01-java-evolution/lesson01-02/README.md)

- [第 1.3 节 LTS 与版本发布机制](part01-foundation/chapter01-java-evolution/lesson01-03/README.md)

- [第 1.4 节 JEP、JSR、JLS、JVMS](part01-foundation/chapter01-java-evolution/lesson01-04/README.md)

- [第 1.5 节 预览与孵化机制](part01-foundation/chapter01-java-evolution/lesson01-05/README.md)

- [第 1.6 节 JDK 发行版及授权区别](part01-foundation/chapter01-java-evolution/lesson01-06/README.md)

- [第 2.1 节 JDK 8、11、17、21、25、27 环境管理](part01-foundation/chapter02-multi-jdk-environment/lesson02-01/README.md)

- [第 2.2 节 JAVA_HOME 与版本切换](part01-foundation/chapter02-multi-jdk-environment/lesson02-02/README.md)

- [第 2.3 节 IDEA 多 SDK 配置](part01-foundation/chapter02-multi-jdk-environment/lesson02-03/README.md)
- [第 2.4 节 Maven Toolchains](part01-foundation/chapter02-multi-jdk-environment/lesson02-04/README.md)

- [第 2.5 节 `--release` 编译参数](part01-foundation/chapter02-multi-jdk-environment/lesson02-05/README.md)

- [第 2.6 节 字节码版本兼容性](part01-foundation/chapter02-multi-jdk-environment/lesson02-06/README.md)

## 当前学习状态

第 1.1 节已讲授、已归档，理论验收通过（选择题 8/8，思考题 21/30，补充验收 9/10），动手实验待确认；第 1.2 节已讲授、已归档，选择题 8/8（100 分），思考题 14/30，首次补充验收 7/10，最终补充验收 9/10，理论验收通过，实验待确认；第 1.3 节已讲授、已归档，选择题 8/8（100 分），思考题 19/30，补充验收 9/10，理论验收通过，实验待确认；第 1.4 节已讲授、已归档，选择题 7/8（87.5 分），思考题14/30，首次补充验收8/10，最终补充验收10/10，第5题及 Collectors.toList 契约复核通过，理论验收通过，实验待确认；第 1.5 节已讲授、已归档，选择题 8/8（100 分），思考题23/30，补充验收8.5/10，理论验收通过，用户实验待确认；第 1.6 节已讲授、已归档，思考题19/30，首次补充8/10（授权通过），jlink专项9/10通过，选择题8/8（100 分），基础理论验收通过，Docker迁移延期至第23.5节补验收，用户实验待确认；第一章讲授、归档及理论验收均为6/6，完整验收0/6（用户实验及延期项待确认），第 2.1 节已讲授并归档实践指南，本机盘点通过（原生Zulu8、jenv；终端8与Maven25不一致），jenv健康检查通过；Temurin21/25工具链及JEP493实验通过，jenv注册成功，实验思考题29/30与JdkProbe实测通过，临时选择通过，理论及核心实践完整验收通过（11/17/27按需延期）；第 2.2 节已讲授并归档，当前基线、Maven包装器及显式JAVA_HOME对照实测通过，export配置、目录/会话切换恢复及precmd刷新边界实测通过，思考题32/40、补充验收8/10，理论及核心完整验收通过（F选做及G真实项目配置未执行）；第 2.3 节完整验收通过；第 2.4 节 A、B 已实测，C 已由助手复核，理论待答。第 2.5 节 `--release`，ct.sym 选做和实验 A–C 实操通过，[B1 与 B3 补充验收](part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#runtime-followup)通过，[正式第 1 题](part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#theory-q1)首次 7/10，[第 2 题](part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#theory-q2)首次 6.5/10，[第 3 题](part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#theory-q3)首次 8/10，[第 4 题](part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#theory-q4)首次 7.5/10。四题首次合计 29/40，[综合补充验收](part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#final-review) 8.5/10，本节完整验收通过。第 2.6 节字节码版本兼容性已开讲并归档，学员[实验 A](part01-foundation/chapter02-multi-jdk-environment/lesson02-06/assessment.md#experiment-a-result)、[实验 B](part01-foundation/chapter02-multi-jdk-environment/lesson02-06/assessment.md#experiment-b-result)通过，下一步为[实验 C](part01-foundation/chapter02-multi-jdk-environment/lesson02-06/experiments.md#jar)，理论待答。第二章讲授与归档 6/7，理论与完整验收各 4/7。详见[学习进度](docs/01-learning-progress.md)。

## 维护约定

以仓库中的课程总纲、进度表及正式讲义为长期记录。每节课程独立保存讲义、示例、练习和答案，引用官方资料；未实际运行的实验必须如实标注。课程不收集公司内部代码、凭据或个人敏感信息。

新会话先读取 AGENTS.md、仓库组织约定及学习进度，再继续课程。
