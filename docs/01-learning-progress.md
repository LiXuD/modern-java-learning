# 学习进度

最后更新：2026-12-22

## 当前状态
- 课程：Java 8 到 Java 25：现代 Java 开发进阶（扩展关注 JDK 26、27）
- 当前篇：第一篇 学习准备与 Java 8 基线
- 当前章：第 02 章 多版本开发环境
- 最近完成：[2.5 `--release` 编译参数](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#final-review)
- 第 01 章：已讲授/归档6/6，理论验收通过：6/6 节；完整验收：0/6 节（用户实验待确认；1.6 Docker专项延期至23.5）
- 第 02 章：已讲授/归档6/7，理论验收4/7，完整验收4/7（2.1–2.3、2.5 通过，2.4 理论待答，11/17/27 按需延期）
- 当前学习：[2.6 字节码版本兼容性](../part01-foundation/chapter02-multi-jdk-environment/lesson02-06/README.md)，讲义已归档，学员实验 A、B 通过，C 与理论待验收。下一节为 2.7 多模块学习仓库搭建。
- 下一步：完成 [2.6 实验 C](../part01-foundation/chapter02-multi-jdk-environment/lesson02-06/experiments.md#jar)，核对同一多版本 JAR 在 Java 8 和 25 下选中的 Class。另保留 [2.4 三道思考题](../part01-foundation/chapter02-multi-jdk-environment/lesson02-04/exercises.md)。全局 Zulu 8 与 export 保留，真实项目不改。第一章实验和先前延期项保持原计划。

## 第 01 章小节状态

| 编号 | 小节 | 讲授 | 实验/验收 | 归档 |
| --- | --- | --- | --- | --- |
| 1.1 | Java SE、JDK、JRE、JVM 的关系 | 已讲授 | 理论验收通过；选择题 8/8（用户自报），思考题 21/30，补充验收 9/10；实验待确认 | 已归档（[讲义](../part01-foundation/chapter01-java-evolution/lesson01-01/README.md)） |
| 1.2 | Oracle JDK 与 OpenJDK | 已讲授 | 理论验收通过；选择题 8/8（100 分）；思考题 14/30；首次补充 7/10；最终补充 9/10；实验待确认 | 已归档（[讲义](../part01-foundation/chapter01-java-evolution/lesson01-02/README.md)） |
| 1.3 | LTS 与版本发布机制 | 已讲授 | 理论验收通过；选择题 8/8（100 分）；思考题 19/30；补充验收 9/10；实验待确认 | 已归档（[讲义](../part01-foundation/chapter01-java-evolution/lesson01-03/README.md)） |
| 1.4 | JEP、JSR、JLS、JVMS | 已讲授 | 理论验收通过；选择题 7/8（87.5 分）；思考题 14/30；首次补充 8/10；最终补充 10/10；实验待确认 | 已归档（[讲义](../part01-foundation/chapter01-java-evolution/lesson01-04/README.md)） |
| 1.5 | 预览与孵化机制 | 已讲授 | 理论验收通过；选择题 8/8（100 分）；思考题 23/30；补充验收 8.5/10；用户实验待确认（助手环境21部分实测） | 已归档（[讲义](../part01-foundation/chapter01-java-evolution/lesson01-05/README.md)） |
| 1.6 | JDK 发行版及授权区别 | 已讲授 | 理论验收通过；选择题8/8（100 分）；思考题19/30；首次补充8/10；jlink专项9/10；Docker延期至23.5，用户实验待确认（助手21单环境实测） | 已归档（[讲义](../part01-foundation/chapter01-java-evolution/lesson01-06/README.md)） |

## 1.1 学习验收
2026-11-27：用户确认选择题已答完并提交三道思考题。思考题已评审（7、8、6 分，共 21/30，形成性评分）；详见 [作业评审](../part01-foundation/chapter01-java-evolution/lesson01-01/assessment.md)。随后用户确认选择题全对（8/8），补充验收题已通过（9/10）。理论验收通过；实验结果尚未提供。以下勾选按已有证据更新。
- [x] 区分 Java SE、JDK、JRE、JVM（选择题）
- [x] 区分 JVM 规范与 HotSpot 实现（选择题）
- [x] 理解 JDK 8、9、11、25 的目录结构和运行时分发差异
- [x] 理解字节码版本与跨平台机制（选择题）
- [ ] 完成 JavaEnvironment 环境检查实验
- [ ] 完成 RuntimeStructure 运行时结构实验
- [x] 理解 jlink 的基本用途及模块裁剪与兼容性修复的区别
- [ ] 现代 JDK 环境就绪后完成 jlink 实验
- [x] 完成选择题作答（用户确认）
- [x] 选择题达到 80 分以上（8/8，100 分，用户自报）
- [x] 完成三道思考题并接受评审
- [x] 补充验收通过：jdeps 与 jlink 的区别、先修复兼容性再构建镜像；补充强调镜像生成后还需回归测试。

## 1.2 学习验收
2026-11-27：选择题 8/8，100 分，已通过选择题验收；随后三道思考题已提交，评审 5、7、2 分，共 14/30；首次补充验收 7/10，内部生产选型、许可证区别、独立业务源码及 NFTC 限制回答正确；最终补充验收 9/10，GPLv2 修改权及分发义务通过，补充强调完整对应源码范围。详见 [验收记录](../part01-foundation/chapter01-java-evolution/lesson01-02/assessment.md)。理论综合验收通过；实验待确认，其他授权节点及工程验证细节后续复习。
- [x] 区分上游项目与发行版（选择题及思考题二）
- [x] 区分 Oracle JDK、Oracle OpenJDK 及许可证（选择题及补充验收）
- [x] 理解 Oracle JDK 21 更新授权节点及内部生产使用边界（补充验收；其他节点后续复习）
- [ ] 后续复习：TCK、支持与实际工程回归测试的边界（选择题已通过，工程场景细节在后续章节巩固）
- [ ] 环境识别和授权判断实验
- [ ] 同主版本发行版对照实验（第 02 章可补做）
- [x] 选择题至少 7/8 正确（8/8，100 分）
- [x] 三道思考题已提交并评审（14/30）
- [x] 补充理论验收已作答并评审（7/10）：OTN 内部生产限制、NFTC 收费分发限制及独立业务源码已掌握
- [x] 最后补充验收通过（9/10）：GPLv2 修改权、版权与许可声明、分发对应源码义务；完整对应源码范围已纠偏
- [x] 理论综合验收通过
- [ ] 完整验收（实验待确认）

## 1.3 学习验收
2026-12-09：选择题 8/8，100 分，用户提交满分成绩；三道思考题已提交并评审（7、4、8 分，共 19/30）；最终补充验收通过（9/10），纠偏实际商业授权及容器更新后的验证。详见 [验收记录](../part01-foundation/chapter01-java-evolution/lesson01-03/assessment.md)。理论综合验收通过，实验待确认。
- [x] 理解半年功能发布与安全更新节奏（选择题和思考题三）
- [x] 区分 LTS、非 LTS、GA、EA、RC、Preview（选择题覆盖的知识点；RC 细节后续复习）
- [x] 区分维护、授权与支持期限（补充验收通过）
- [x] 理解版本号规则及 Runtime.Version 基本用途（选择题和思考题三；API 实验待确认）
- [x] 理解 CPU/CSPU 与补丁维护基本流程（PSU/BPR 细节后续复习）
- [x] 补充验收通过（9/10）：许可与维护独立、发行商独立性、jlink/容器重新构建；部署与版本核查细节已补充，后续实践巩固
- [ ] 环境识别、版本比较及生命周期评估实验（现代实验第 02 章可补做）
- [x] 选择题至少 7/8 正确（8/8，100 分）
- [x] 三道思考题已提交并评审（19/30）
- [x] 理论综合验收通过
- [ ] 完整验收（实验待确认）

## 1.4 学习验收
2026-12-10：选择题 7/8（87.5 分），通过；实际作答已提交并核分。第5题误选 JLS，正确为 JVMS；三道思考题已评审（4、6、4 分，共14/30），首次补充验收8/10，官方资料定位及第5题错题复核通过；最终补充验收10/10，Collectors.toList 契约复核通过；编译/反汇编术语已纠偏。理论综合验收通过，实验待确认。详见 [验收记录](../part01-foundation/chapter01-java-evolution/lesson01-04/assessment.md)。
- [x] 区分 JEP/JSR 与 JLS/JVMS/API 的基本职责（选择题及补充验收；JCP/RI/TCK 后续复习）
- [x] 区分 JEP 流程状态与特性成熟度（选择题）
- [x] 核对 Record 版本、语言及 Class 规范（编译阶段细节已纠偏）
- [x] Stream.toList 与 Collectors.toList 契约（最终复核通过，显式可修改集合收集方式正确）
- [x] 区分字符串拼接规范、编译产物与实际性能（工具术语已纠偏）
- [ ] 文档核验及实验（现代实验第02章可补做）
- [x] 选择题至少 7/8 正确（7/8，87.5 分）
- [x] 第5题错题复核通过：JLS 与 JVMS 的边界、Record 属性结构
- [x] 三道思考题已提交并评审（14/30）
- [x] 首次补充验收已作答并评审（8/10）
- [x] 最后补充验收通过（10/10）：Collectors.toList 的类型及可修改性无保证
- [x] 理论综合验收通过
- [ ] 完整验收（实验待确认）

## 1.5 学习验收
2026-12-11：选择题 8/8（100 分），通过；用户实际作答与仓库标准答案一致，无错题。详见 [验收记录](../part01-foundation/chapter01-java-evolution/lesson01-05/assessment.md)。三道思考题已提交并评审（8、8、7分，共23/30）；最终补充验收8.5/10通过；参数职责及交付验证原则已掌握，嵌套JAR、测试JVM与实际部署配置及正式替代细节已补充，理论综合验收通过；用户实验待确认。
- [x] 区分成熟度、GA/LTS、JEP交付状态（选择题及思考题）
- [x] 同版本预览编译/运行参数与65535字节码（跨版本迁移判断正确）
- [x] 孵化模块、实验性VM参数与正式特性区别（补充验收通过）
- [x] 基本掌握Record、String Templates、Vector、Structured Concurrency 演进核验（选择题及思考题）
- [x] 企业隔离、审批、升级退出及回滚策略（补充验收通过；具体测试与交付配置待实践）
- [ ] 用户文档核验及实验（现代实验第02章可补做；助手21实测不等于用户完成）
- [x] 选择题至少7/8正确（8/8，100 分）
- [x] 三道思考题已提交并评审（23/30）
- [x] 补充验收通过（8.5/10）：模块解析/预览/实验选项、实际JAR及退出措施；测试与部署细节已补充
- [x] 理论综合验收通过
- [ ] 完整验收（用户实验待确认）

## 1.6 学习验收
2026-12-14：三道思考题评审8、5、6分，共19/30。选择题8/8（100 分）已核对实际作答与标准答案；首次补充8/10，商业授权/支持及GPL对应源码通过，jlink最终专项9/10通过，Docker按用户要求延期至23.5节；基础理论综合验收通过，完整验收待用户实验及延期项。详见 [验收记录](../part01-foundation/chapter01-java-evolution/lesson01-06/assessment.md)。
- [x] 基本掌握主流发行版与选型（选择题及思考题通过）
- [x] 许可、更新、商业支持及生命周期指标（商业支持边界补充通过）
- [x] 内部生产、商业分发、容器/jlink合规（完整对应源码补充通过，实际合规审计未执行）
- [x] 理解规范兼容与发行版实际差异（具体业务验证待实践）
- [x] 基本掌握企业选型与持续维护、回滚方案（jlink重建部署理论通过；Docker专项另行延期）
- [ ] 用户文档核验及实验（助手单环境21实测不等于用户完成）
- [x] 选择题至少7/8正确（8/8，100 分）
- [x] 三道思考题已评审（19/30）
- [x] 首次补充验收已评审（8/10）：授权通过，运行时重建部署待复核
- [x] 最终补充验收：jlink重新构建、部署及实际进程验证（9/10）
- [ ] 延期验收：Docker运行时迁移（第23.5节学习后补做；不阻塞第1章基础理论验收）
- [x] 理论综合验收通过
- [ ] 完整验收（用户实验及Docker延期项待完成）

## 第 02 章小节状态

| 编号 | 小节 | 讲授/归档 | 实验/验收 |
| --- | --- | --- | --- |
| 2.1 | JDK 8、11、17、21、25、27 环境管理 | 已讲授并归档（[讲义](../part01-foundation/chapter02-multi-jdk-environment/lesson02-01/README.md)） | 本机盘点通过，原生Zulu8已选定；jenv健康检查通过，全局Zulu8、export同步待配置；Temurin21/25工具链与JEP493实验通过，jenv注册成功，实验思考题29/30及JdkProbe实测通过，jenv临时选择通过；理论及实践综合验收通过（核心8/21/25范围，11/17/27按需延期） |
| 2.2 | JAVA_HOME 与版本切换 | 已讲授并归档（[讲义](../part01-foundation/chapter02-multi-jdk-environment/lesson02-02/README.md)） | A/B/C/D及E实测通过；思考题32/40，补充验收8/10；理论及完整验收通过（F选做、G实际项目配置未执行） |
| 2.3 | IDEA 多 SDK 配置 | 已讲授并归档（[讲义](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/README.md)） | A–E 实操通过；首次 32/40，补充通过；理论与完整验收通过 |
| 2.4 | Maven Toolchains | 已讲授并归档（[讲义](../part01-foundation/chapter02-multi-jdk-environment/lesson02-04/README.md)） | A、B 实测通过（Maven 25 / javac 21 / Class 52.0）；C 助手本机复核通过，理论与完整验收待完成 |
| 2.5 | `--release` 编译参数 | 已讲授并归档（[讲义](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/README.md)） | 学员 ct.sym 选做及 A–C 实操通过，B1 与 B3 补充验收通过，首次 29/40（72.5%），综合补充 8.5/10，理论及完整验收通过 |
| 2.6 | 字节码版本兼容性 | 已讲授并归档（[讲义](../part01-foundation/chapter02-multi-jdk-environment/lesson02-06/README.md)） | 学员 A、B 通过，C 与理论待完成 |
| 2.7 | 多模块学习仓库搭建 | 未开始 | 待做 |

## 2.1 学习验收
- [x] 用户本机盘点（实际输出已核对）
- [x] 原生架构及8基线选择（已有Zulu8）
- [x] 核查jenv状态（0.5.5，健康检查通过，全局Zulu8）
- [x] Temurin21/25安装（java_home及系统目录输出确认）
- [x] Temurin21/25实际java/javac/jlink版本及ARM64核验；JEP493本地链接实测通过
- [x] 注册Temurin21/25到jenv（完整发行版别名已出现，全局Zulu8不变）
- [x] 临时选择新JDK、核对java/javac实际路径及版本（用户实测通过，全局Zulu8不变）
- [x] 11/17/27按需验证或记录延期原因（11/27暂缓安装，17保留旧版、更新及实测按需；未视为已安装六版本）
- [x] JdkProbe实际8/21/25编译运行、javap版本核对及8→25跨版本运行
- [x] 三道实验思考题（29/30，通过）
- [x] 实践与理论综合验收
- [x] 完整验收（本节核心必做范围，其他版本延期已记录）
- [ ] 第一章遗留实验按[补做计划](../part01-foundation/chapter02-multi-jdk-environment/lesson02-01/chapter01-backlog.md)逐项完成；Docker专项23.5后补验收

## 2.2 学习验收
- [x] A 当前基线与Maven包装器（用户实测）
- [x] B Maven显式JAVA_HOME两版本对照（用户实测：Zulu8、Temurin25、默认Homebrew25均正常）
- [x] C export插件受控启用/验证（用户实测通过，回退方案已讲授）
- [x] D 临时目录local/shell/单命令优先级及恢复（用户实测）
- [x] E precmd刷新边界选做（用户实测通过）
- [x] 四道思考题首次评审（32/40）
- [x] 关键概念补充验收（8/10）与理论验收
- [x] 完整验收（核心必做范围；F选做、G实际项目配置未执行）

## 2.3 学习验收
- [x] A1 [本机安装、启动日志、已登记 SDK、外部 shell](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#mac-baseline)
- [x] A2 [About、已登记与自动检测 SDK](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#idea-observed)，项目设置在 B–E 分项核验
- [x] B [三套 SDK 与独立实验工程](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#project-verified)，两道随堂题已反馈，不计正式成绩
- [x] C1 [模块 SDK、语言级别与四问讲评](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#modules-verified)
- [x] C2 三个模块的字节码目标已核对，[API 随堂题已讲评](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#api-check)
- [x] C2 [String.strip 补充题讲评、8 与 21 现有 Class 检查](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#strip-check)
- [x] C2 [三模块统一包名、产物及命令行运行](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#class-check)
- [x] C2-2.1 [IDEA Application：legacy8 在 Zulu 8 上运行](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#app-legacy8-zulu8)
- [x] C2-2.2 [IDEA Application：legacy8 的 52.0 字节码在 Temurin 25 上运行](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#app-legacy8-temurin25-result)
- [x] C2-2.3 [IDEA Application：Temurin 21/25 原生目标运行](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#app-native-results)
- [x] C2 [只读核对 IDEA Java 编译器选项](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#c2-compiler-result)
- [x] C2 [IDE Terminal 与 Application 对照](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#c2-terminal-result)
- [x] D1 [独立 Maven 项目导入与 JDK 设置只读记录](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#d1-import-result)
- [x] D2 [Maven Runner 的 Temurin 25 实测](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#d2-runner25-result)
- [x] D3 [Temurin 25 Runner 构建成功，产物 Class 52.0](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#d3-class52-result)
- [x] D4 [Zulu 8 Runner JVM 实测](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#d4-runner8-result)
- [x] E [Runner 恢复原「使用项目 SDK」设置](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#e-restored)
- [x] E [独立终端全局 Zulu 8 与 JAVA_HOME 复核](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#e-shell-result)
- [x] [正式思考题第 1 题：7/10](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#theory-q1)
- [x] [正式思考题第 2 题：9/10](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#theory-q2)
- [x] [正式思考题第 3 题：9/10](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#theory-q3)
- [x] [正式思考题第 4 题：7/10；首次合计 32/40](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#theory-q4)
- [x] 补充验收：本机配置恢复思路正确
- [x] [补充验收：CI 实际 JVM 与字节码目标，理论通过](../part01-foundation/chapter02-multi-jdk-environment/lesson02-03/assessment.md#section-complete)
- [x] 完整验收（A–E、理论均通过；F 选做未执行）

## 2.4 学习验收
- [x] [A、B 环境与编译](../part01-foundation/chapter02-multi-jdk-environment/lesson02-04/assessment.md#b-local-result)，Maven JVM 25、javac 21、目标 8
- [x] [C 助手本机复核](../part01-foundation/chapter02-multi-jdk-environment/lesson02-04/assessment.md#c-local-result)，Zulu 8 探针通过，空映射按预期失败，交互环境保留
- [ ] 三道思考题与理论验收
- [ ] 完整验收

## 2.5 学习验收
- [x] [开场随堂题已讲评](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#flip-feedback)，已识别返回类型可能影响解析，后续已结合 pop 复述，不计正式分
- [x] [父类引用随堂题](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#parent-flip)三问判断正确，已补充引用拓宽和对象类型的区别，不计正式分
- [x] [历史 API 来源随堂题](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#ct-sym-result)已讲评，识别出 JDK 内置历史信息，助手已验证签名加载，不计正式分
- [x] [选做 ct.sym 第一步](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#ct-sym-list)学员回传文件大小与归档开头，已确认可读
- [x] [选做 ct.sym 第二步](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#ct-sym-groups-result)学员筛选通过，Java 11 两条路径预测正确，Java 8 路径已补讲版本前缀
- [x] [选做 ct.sym 第三步前半](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#ct-sym-load11)学员回传 Java 11 目标的两条实际加载路径，均与预测一致
- [x] [选做 ct.sym 两份 Class 对照](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#ct-sym-compare-result)学员四题判断正确，已讲评指令生成与执行的区别。Java 8 目标加载日志已在实验 A 补核
- [x] [选做 ct.sym 第四步](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#ct-sym-declarations-result)学员读出 Java 8 的 Buffer.flip 声明及 ByteBuffer 继承关系，观察题 2/2
- [x] [助手复现](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md)，JDK 21、25 两组编译与真实 8 运行
- [x] [实验 A](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#experiment-a-result) 学员核对两份 52.0 的返回类型差异，已讲评语法、平台 API 与版本检查的边界
- [x] [实验 B](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#experiment-b-result) 学员三组运行实测通过，退出码依次为 1、0、0
- [x] [实验 C](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#experiment-c-result) 学员核对 strip 在 release 8 编译失败、release 11 编译通过并在 Java 25 运行成功
- [x] [B1 与 B3 补充验收](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#runtime-followup) 通过，已识别返回类型差异并讲评编译期与运行期类库的区别
- [x] [正式理论第 1 题](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#theory-q1)首次 7/10，需巩固原构建的编译器证据与原制品的运行验证
- [x] [正式理论第 2 题](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#theory-q2)首次 6.5/10，需巩固源码签名、方法解析与 pop 的先后关系
- [x] [正式理论第 3 题](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#theory-q3)首次 8/10，需巩固 release 8 下的 flip 绑定及主类加载失败的时机
- [x] [正式理论第 4 题](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#theory-q4)首次 7.5/10，识别了版本冲突与 Java 8 运行验证，依赖检查及业务路径覆盖已在补充题中复核
- [x] [综合补充验收](../part01-foundation/chapter02-multi-jdk-environment/lesson02-05/assessment.md#final-review) 8.5/10，首次 29/40 保留，理论验收通过
- [x] 本节完整验收通过

## 2.6 学习验收
- [x] [助手本机复现](../part01-foundation/chapter02-multi-jdk-environment/lesson02-06/assessment.md)，文件头、跨版本启动、多版本 JAR 和历史预览对照，未计入学员验收
- [x] [学员实验 A](../part01-foundation/chapter02-multi-jdk-environment/lesson02-06/assessment.md#experiment-a-result) 三组文件头核对通过，随堂观察题已讲评
- [x] [学员实验 B](../part01-foundation/chapter02-multi-jdk-environment/lesson02-06/assessment.md#experiment-b-result) 实测通过，三道随堂题均正确
- [ ] 学员 C 实操，预览实操选做
- [ ] 四道理论题与理论验收
- [ ] 完整验收

## 归档状态
- [x] README 初始化
- [x] 仓库组织、目录约定、长期维护机制
- [x] AGENTS 协作规范
- [x] 课程教学规范
- [x] 当前学习状态
- [x] 完整 12 篇 48 章课程大纲
- [x] 版本、JEP、API 索引及迁移清单（V1.0 初始索引，逐节补充核验）
- [x] 1.1 完整讲义、实验源代码、练习、答案、官方资料
- [x] 1.2 完整讲义、实验源代码、练习、答案、官方资料
- [x] 1.3 完整讲义、实验源代码、练习、答案、官方资料
- [x] 1.4 完整讲义、实验源代码、练习、答案、官方资料
- [x] 1.5 完整讲义、隔离实验源代码、练习、答案、官方资料
- [x] 1.6 完整讲义、实验、选型模板、练习、答案、官方资料
- [x] 2.1 完整实践指南、Probe源码、练习、答案、官方资料、第一章遗留实验计划及验收记录
- [x] 2.2 完整讲义、分步实验、EnvironmentProbe源码、练习、答案、官方资料及验收记录
- [x] 2.3 完整讲义、IDE分步实验、SdkProbe源码、隔离Maven POM、练习、答案、官方资料及验收记录
- [x] 2.4 讲义、隔离 Maven 项目、映射模板、练习、答案、官方资料及验收记录
- [x] 2.5 讲义、三个 Java 探针、复核脚本、实验、练习、答案、官方资料及验收记录
- [x] 2.6 讲义、VersionProbe、分步脚本、实验、练习、答案、官方资料与验收记录

## 状态定义
未开始：尚未讲授；已讲授：课程内容已提供；实验完成：有实测或用户确认；理论验收通过：课后题与补充理论验收达到要求；完整验收通过：理论和规定实验均达到要求；已归档：完整文件实际写入并确认远端存在。各维度独立记录。

## 学习记录
2026-11-26：已讲授 1.1，涉及 Java 平台概念、JDK 8 与 9+ 模块化运行时、JDK 11 Oracle 分发变化、字节码兼容性、jrt 资源访问、jlink、自定义运行时与部署方式。代码输出为示例或预期结果，尚未验证用户实验结果。

2026-11-26：归档课程总纲 V1.0（12 篇、48 章、441 个编号子节、228 小时）；本次不改变讲授及验收状态。

2026-11-26：归档四份辅助资料 V1.0，学习状态不变。

2026-11-26：第 1.1 节完整归档，3 个 Java 源文件及实验、练习、参考答案、参考资料已保存。尚未执行 JDK 8/25 实验，用户验收状态不变。

2026-11-27：选择题已作答，成绩待确认；三道思考题已提交并评审为 21/30。新增 assessment.md；未确认实验完成，验收进行中。

2026-11-27：用户报告选择题全对（8/8）；补充验收回答 C→B→D→A，依赖分析、修复、完整 JDK 测试与镜像构建顺序正确，评分 9/10。原题 D 同时包含裁剪前后验证，实际应为 C→B→D1→A→D2。理论验收通过，实验待确认，可继续 1.2。

2026-11-27：讲授并归档 1.2；核对 Oracle JDK 21.0.13 OTN 转换，保留 1.1 理论通过与实验待确认。1.2 作业、实验和验收尚未完成。

2026-11-27：记录第 1.2 节选择题满分，新增 assessment.md；思考题和实验待确认，理论综合验收进度保持 1/6。

2026-11-27：第 1.2 节三道思考题评审 14/30（5、7、2），保留选择题满分；新增纠偏和补充验收题，理论通过仍为 1/6，实验未确认。

2026-11-27：第 1.2 节首次补充验收 7/10；仅 GPLv2 修改及分发义务待补充，保留原成绩，理论综合验收仍为 1/6，实验未确认。

2026-11-27：第 1.2 节最终补充验收 9/10，通过；纠偏完整对应源码范围。理论验收累计 2/6，完整验收 0/6（实验待确认）。可继续 1.3。

2026-12-07：讲授并归档 1.3；核对 JDK 27 GA、25 LTS、28 EA、29 计划及新增 CSPU 安全更新，保留 1.1/1.2 理论通过与实验待确认；1.3 尚待验收。

2026-12-09：记录第 1.3 节选择题 8/8（100 分），新增 assessment.md；思考题与实验待确认，理论验收仍为 2/6。

2026-12-09：第 1.3 节思考题评审 19/30（7、4、8），保留选择题 8/8；待补充许可与维护期限、发行商独立性、定制运行时及容器更新验证。理论验收仍为 2/6，实验待确认。

2026-12-09：第 1.3 节最终补充验收 9/10，通过；保留选择题 100 分和思考题 19/30，理论累计 3/6，完整验收 0/6；可继续 1.4，实验待确认。

2026-12-09：讲授并归档 1.4，官方证据体系、Record 14/15 预览及16正式、Stream.toList Since 16、拼接实现差异；待验收，保留1.1–1.3理论通过。

2026-12-10：第 1.4 节选择题 7/8（87.5 分）通过，记录实际作答和第5题错题纠偏；思考题、实验及理论综合验收待确认，理论累计 3/6。

2026-12-10：第1.4节思考题14/30（4、6、4），记录官方核验方法与补充题；第5题待复核，理论通过仍为3/6，实验待确认。

2026-12-10：第1.4节首次补充验收8/10；第5题复核通过，官方资料定位和规范/实现区分基本掌握；仅 Collectors.toList 契约待最终复核。理论通过仍为3/6，实验待确认。

2026-12-10：第1.4节最终补充验收10/10，Collectors.toList 契约复核通过；理论综合验收通过，累计4/6，完整验收0/6；可继续1.5，实验待确认。保留全部历史成绩。

2026-12-10：讲授并归档1.5；JEP11/12、预览字节码及孵化/实验状态、String Templates撤回，助手21环境实测三个例子；25等实验为预期，用户作业/实验待验收；1.1–1.4理论通过保持。

2026-12-11：第 1.5 节选择题 8/8（100 分）通过，已记录实际作答；思考题、用户实验及理论综合验收待确认，理论累计 4/6。

2026-12-11：第1.5节思考题评审23/30（8、8、7），保留满分选择题；参数边界和真实交付验证待补充，理论通过4/6，用户实验待确认。

2026-12-11：第1.5节最终补充验收8.5/10，通过；保留选择题100分、思考题23/30。理论累计5/6，完整验收0/6，用户实验待确认；可继续1.6。

2026-12-11：讲授归档1.6，核对六家发行商许可与不同生命周期指标、企业选型及商业分发；近期Temurin路线图更新，旧缓存差异已记录。助手Debian21实测release8冒烟，跨发行版及用户实验待确认。第一章讲授/归档6/6，理论仍5/6，完整0/6；1.6验收后进入2.1。

2026-12-14：第1.6节思考题19/30（8、5、6），选择题未提交；两项补充验收待答。第一章理论5/6、完整0/6不变。

2026-12-14：第1.6节首次补充8/10（授权4.5/5，实际运行时3.5/5），许可/支持和对应源码通过；运行时重建与部署顺序待最终复核，选择题未提交，理论仍5/6，完整0/6。

2026-12-14：第1.6节jlink专项9/10通过；Docker按用户要求延期至第23.5节补验收，未作答不计分；本节理论综合验收仅待选择题，完整验收仍待用户实验及延期项。

2026-12-14：第1.6节选择题8/8（100 分），实际作答与标准答案一致，无错题。思考题19/30、首次补充8/10、jlink专项9/10均保留；基础理论综合验收通过。第一章讲授、归档及理论验收6/6，完整验收0/6；选择题累计47/48（97.92%，其中1.1为用户自报）。Docker专项延期至23.5节，用户实验待确认。可进入2.1。

2026-12-14：开始2.1，依据Apple Silicon macOS实践场景，Temurin8 cask为Intel，缺8时推荐原生Zulu8，其余Temurin；不覆盖现有环境。核对官方安装及cask政策、更新系列；助手Linux21 release8 Probe实测通过。2.1讲授归档完成，用户第一步盘点待提交，安装/验收未执行；第一章理论6/6、完整0/6和Docker延期不变。

2026-12-14：用户本机盘点通过，macOS15.8.1 ARM64；发现5套已注册JDK及Homebrew OpenJDK25，终端Zulu8、Maven3.9.15运行于Homebrew25，JAVA_HOME未设置，已有jenv。保留原生8及现有环境；下一步检查jenv并安装验证Temurin21/25。未验证其余编译工具及Probe，第一章遗留实验与Docker延期不变。

2026-12-14：用户实际jenv检查通过，0.5.5，全局选择zulu64-1.8.0.442，java/javac均经shims，插件目录无输出，JAVA_HOME未设置。保留当前全局设置，export同步及Maven对齐留至2.2/2.4；下一步安装Temurin21/25并按准确路径验证。未确认新JDK安装或Probe实测。

2026-12-14：用户安装Temurin21.0.13.1与25.0.5.1，均ARM64且被java_home识别；全局Zulu8不变，新JDK尚未注册jenv。用户观察下载包约200MB与137MB；官方Adoptium确认24+启用JEP493，25默认不附jmods，解释约31.5%体积差异；本机目录和jlink运行待核验。补充JEP493索引及1.1实验边界，无新增API条目。

2026-12-14：用户本机实测Temurin21.0.13.1+2和25.0.5.1+2工具版本、ARM64通过；21 JMOD 79M/总335M，25无JMOD/总294M；25 jlink从运行时镜像链接java.base并成功启动。1.1实验3部分证据已归档，Hello/模块列表/体积仍待补做；下一步jenv注册及Probe。未将2.1或第一章完整验收标为完成。

2026-12-14：用户实际jenv versions确认新增temurin64-21.0.13.1、temurin64-25.0.5.1及完整版本别名，旧Oracle/GraalVM别名仍在，全局zulu64-1.8.0.442不变且java/javac均1.8.0_442。注册成功；实际新别名指向及Probe待验证。保留默认环境，11/17/27按需补齐，第一章遗留项不变。

2026-12-14：第2.1节三道实验思考题评审9/10、10/10、10/10，合计29/30，通过；纠偏Class版本由编译目标决定（非编译器主版本必然决定）、旧javap解析新Class的边界。用户本轮未提交临时选择与Probe实际输出，不标记实验或综合验收完成；11/17/27状态待确认，历史实验及Docker延期不变。

2026-12-14：用户本机JdkProbe三版本编译/运行PASS，实际Class major52/65/69、minor0；25执行8产物PASS，运行时java.class.version=69.0，原Class仍52.0。第一章身份及Class实验获得部分复用证据；未执行release或反向兼容性测试。临时jenv选择及11/17/27安排待确认，综合验收暂未标记通过。

2026-12-14：用户实际JENV_VERSION选择Temurin21/25成功，java/javac路径及版本符合预期，结束后全局Zulu8不变。2.1核心范围理论/实践完整验收通过，第二章理论及完整均1/7；11/27暂缓、17保留旧版待按需更新验证，系课程安排而非六版本全部实测。下一节2.2；第一章完整0/6及Docker延期不变。

2026-12-14：开始2.2；核验jenv0.5.5标签源码、zsh与Maven/Homebrew官方资料，确认precmd刷新JAVA_HOME边界；课程归档，用户先执行A/B，export、local/shell及其他实验待确认；不修改全局8或真实项目版本文件，无新增JEP/API，第一章及2.1延期项保留。

2026-12-16：2.2 A基线通过；jenv0.5.5全局Zulu8、无JENV_VERSION/JAVA_HOME/JDK_HOME、无已列出插件；Maven3.9.15仍使用Homebrew OpenJDK25.0.2。本机包装脚本确认JAVA_HOME未设或为空时默认Homebrew OpenJDK路径，否则保留传入值并exec实际mvn。显式JAVA_HOME对照B及export/local/shell实测仍待提交；未改变本机或全局配置。

2026-12-16：2.2 B实测通过。Maven3.9.15显式JAVA_HOME分别使用Zulu1.8.0_442与Temurin25.0.5.1；结束后JAVA_HOME仍未设置、jenv全局及java仍Zulu8、默认Maven仍Homebrew25.0.2。证实本机包装器允许覆盖默认JDK，单次赋值不持久改变父Shell。仅验证Maven启动，未验证构建或插件兼容性。下一步C启用export后新开终端检查，D待执行，理论及完整验收仍1/7。

2026-12-16：2.2 C实测通过。export链接指向Homebrew jenv0.5.5_2插件目录，doctor三项OK；JAVA_HOME/JDK_HOME与jenv javahome均指向Zulu8注册根目录，java/javac及Maven3.9.15运行时均为Zulu1.8.0_442，原全局版本不变。默认环境不一致问题已解决；D目录/会话切换、Maven同步及恢复实测和理论验收待完成。未修改真实项目配置，理论与完整验收仍1/7。

2026-12-16：2.2 D通过。临时目录local25，子目录继承25；shell21覆盖、单次JENV_VERSION=8覆盖后恢复21；shell --unset恢复local25；local --unset恢复global8。各已检查阶段JAVA_HOME及Maven3.9.15 JVM同步，单命令覆盖只验证java，未测该命令的JAVA_HOME/Maven。全局8不变，export保留。E/F选做，真实项目配置待用户决定；下一步E简短对照与四道思考题，理论与完整验收仍1/7。

2026-12-16：2.2 E选做通过。用户同一行执行jenv shell 25及检查，jenv/java为25，JAVA_HOME仍Zulu8，Maven3.9.15 JVM仍1.8.0_442；下一提示符后JAVA_HOME/Maven均25，shell --unset后恢复全局8。证实jenv0.5.5 zsh export的precmd刷新边界；自动化构建应显式设置并验证目标JDK，不依赖交互提示符。四道理论题待答，F选做未验证、G真实项目配置待决定，理论与完整验收仍1/7。

2026-12-16：2.2四道理论题首次评审5/10、10/10、8/10、9/10，合计32/40（80%）。Q1需区分已给定的JAVA_HOME、jenv shim与Maven自身版本/启动JVM；Q3补充显式JAVA_HOME及版本匹配失败终止；Q4补充子目录继承、shell覆盖和团队别名约定。全部核心实验及E已通过，无须重做；一道关键概念补充验收待答，理论及完整仍1/7。F选做未验证、G真实项目配置须用户决定。

2026-12-16：2.2补充验收8/10（2、2、2、2/4）。前三问正确：shim选25、绝对路径选8、Maven3.9.15运行Zulu8；第四问命令结构正确但错误指定Zulu8而非Temurin25，已纠偏。结合B实际成功指定Temurin25的证据与A–E实测，理论及核心完整验收通过，不再补考，首次32/40保留。第二章理论及完整2/7，下一节2.3；F选做未运行、G真实项目local配置未实施，第一章遗留与原延期不变。

2026-12-16：2.3讲授并归档，核验JetBrains SDK、Module、Java Compiler、JBR、Maven、Terminal及Java25支持等官方文档；IDE版本未确认。助手Linux21执行Probe --release8及默认21编译运行PASS，Class52/65与javap一致；不代替用户IDE/Maven/macOS实验。先A只读盘点，后续隔离项目；不改根POM或.java-version、真实项目、全局Importer/JBR。第二章讲授3/7、理论/完整2/7；第一章及延期保持，无新增JEP/API。

2026-12-16：2.3 A1 助手在学习用 Mac 上确认 IDEA 2026.1、近期启动 JBR 25.0.2、已登记 Zulu 8、GraalVM 21、OpenJDK 17。两套 Temurin 已安装，未见保存条目。修正隔离示例 JDK 8 下受外部 source/target 21 影响的问题，8/21/25 命令行及 Maven 离线对照通过。A2 等待界面核对，IDE 实操及理论未验收。第二章讲授 3/7，理论及完整验收各 2/7。

2026-12-16：2.3 A2 用户界面核对通过。已登记三项，检测列表含两套 Temurin。已核实 Homebrew 三个别名指向同一安装，jenv Zulu 可复用。下一步 B，尚未验收项目、模块、Maven 或 IDE Terminal。第二章理论与完整验收各 2/7。

2026-12-17：2.3 B 通过。截图与工程配置确认项目默认 Temurin 25、正式语言级别 25，原模块继承项目 SDK。两道随堂题已讲评。下一步 C1，尚未执行 IDE 构建与运行。第二章理论及完整验收各 2/7。

2026-12-17：2.3 C1 通过。用户报告与项目持久化配置一致，确认一个继承模块和两个显式配置模块。随堂四问判断正确，未实际切换项目 SDK，不计入正式考核。下一步 C2，第二章理论及完整验收各 2/7。

2026-12-17：C2 项目目标 25、legacy8 目标 8、modern21 目标 21 已保存。助手命令行复现 List.of 在 8 上的方法解析错误，随堂四问已讲评，不计正式分。编译器选项及 IDEA 产物待核，第二章理论和完整验收各 2/7。

2026-12-17：补充题前三问正确，第 4 问异常名正确，缺失的是方法。第 5 问选项方向正确，直接调用 javac 应用 --release 8 替换 -source 8 -target 8。实验工程已见 52.0、65.0，8 模块包名待统一，25 模块待补。命令行运行通过不代替 IDEA Application 验收。第二章理论与完整验收仍各 2/7。

2026-12-17：用户反馈已重编译，核对同名 lab.SdkProbe 三份 Class 为 52.0、65.0、69.0。命令行三组同版本及 8→25 运行均通过。补充 Maven、Gradle 与 IDEA 源码根对照。IDEA Application 尚待验收，第二章理论与完整验收各 2/7。

2026-12-18：承接 2.3 完整验收和 2.4 A、B 实测，补验 2.4 C。按大纲开讲 2.5，保留 2.4 理论待答。两套现代编译器均复现同为 52.0 但调用描述符不同的结果。第二章讲授/归档 5/7，理论及完整验收各 3/7。

2026-12-22：2.5 首次四题 7、6.5、8、7.5 分，合计 29/40。综合补充题 3、1.5、4 分，合计 8.5/10。结合已完成实操，理论与完整验收通过。第二章讲授/归档 5/7，理论与完整各 4/7。2.4 理论待答，下一节 2.6。

2026-12-22：开讲并归档 2.6。助手在真实 Java 8 和 25 对照主类加载与多版本 JAR，另用 21 和 25 对照历史预览。学员从实验 A 开始。第二章讲授/归档 6/7，理论与完整各 4/7。2.4 理论仍待答。

2026-12-22：2.6 学员实验 A 通过，文件头与 javap 一致。已正确预测 55.0 主类无法在 Java 8 进入 main，实际运行待实验 B。随堂题不计正式成绩，第二章理论与完整验收各 4/7。

2026-12-22：2.6 学员实验 B 通过。Java 8 加载 55.0、61.0 主类均在进入 main 前失败。Java 25 的运行时属性为 69.0，三份资源版本保持原值。下一步为实验 C，第二章理论与完整验收各 4/7。
