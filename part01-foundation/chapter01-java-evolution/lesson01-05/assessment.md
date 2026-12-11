# 第 1.5 节学习验收记录

## 选择题（2026-12-11）

- 用户提交实际作答：B、C、A、D、C、B、A、D。
- 仓库标准答案：B、C、A、D、C、B、A、D（见 [solutions.md](solutions.md)）。
- 成绩：8/8（100 分），达到至少 7/8 正确的选择题验收门槛，通过。
- 无错题。

| 题号 | 考察知识点 | 实际作答 | 标准答案 | 结果 |
| --- | --- | --- | --- | --- |
| 1 | LTS 与成熟度 | B | B | 正确 |
| 2 | Preview 定义 | C | C | 正确 |
| 3 | 预览编译与运行参数 | A | A | 正确 |
| 4 | 预览 Class 跨版本限制 | D | D | 正确 |
| 5 | Vector API 模块解析 | C | C | 正确 |
| 6 | String Templates 撤回 | B | B | 正确 |
| 7 | Minor Version 65535 | A | A | 正确 |
| 8 | 企业未定型特性管理 | D | D | 正确 |

## 思考题评审（2026-12-11）

沿用前四节形成性评分，每题10分，总分23/30。保留选择题8/8（100 分）及实际作答，不合并成绩。

| 题目 | 用户回答摘要 | 得分 | 评价 |
| --- | --- | ---: | --- |
| 预览跨版本迁移 | 两方案均不可行，同功能版本限制；JVMS/Javadoc核验；23撤回模板，String.format替换并功能测试；25编译旧源码、运行21旧class两项失败实验 | 8/10 | 核心判断和两项实验正确；须区分A加载失败与B编译参数不合法，官方证据选工具文档及发布说明，迁移需核对模板处理器语义、受影响依赖及成功对照与部署回归。 |
| 不同成熟度技术 | ScopedValue正式、StructuredTaskScope预览（主动查Javadoc）、Vector孵化、紧凑对象头产品；查语言变化表、Javadoc、Migration Guide；三个参数对应不同状态 | 8/10 | 四项状态正确，主动定位官方资料有进步。Vector25第十次、27第十二次，查迁移指南/模块文档而非语言变化表；add-modules 不仅用于孵化，UnlockExperimentalVMOptions 仅解锁实验性选项，不自动启用具体功能；补充具体参数与阶段。 |
| 企业管理 | 不同意父POM全局启用；独立模块与运行环境，正式模块不依赖预览模块，公共组件保持正式；独立编译、跟踪公告、撤回后重构；javac再javap看major/minor | 7/10 | 正确的依赖隔离原则与字节码检查方向。Maven/JPMS/独立进程是不同层面；同一JDK可隔离配置。缺少测试JVM、容器启动与实际进程验证、事前替代/退出与回滚；应扫描实际交付JAR而非重新编译源码，包含依赖和多版本条目。 |

## 纠偏与复习

1. 方案A：JVMS §4.1 规定65.65535仅能由21功能版本JVM且启用预览加载，25即使启用也拒绝。方案B：25 javac仅能启用自身对应的预览，--release 21 --enable-preview非法；查javac/Preview Features文档。JDK23 release notes记录430/459的旧模板设计撤回。String.format、formatted或普通拼接可作简单插值替代，自定义处理器需核对原职责，SQL用参数化。重新编译所有受影响应用/依赖；验证25编译旧语法失败、25加载旧预览class失败，并补充修改后25编译运行成功、javap确认相应class 69.0、功能与部署回归。失败是预期，未实际执行25实验。
2. ScopedValue（506）25正式；StructuredTaskScope（505）第五次预览，编译及运行启用--enable-preview；Vector（508）25第十次孵化，27第十二次，classpath用--add-modules jdk.incubator.vector编译及运行，命名模块可requires；查Migration Guide和模块Javadoc，不是语言变化表。紧凑对象头24 JEP450实验、25 JEP519产品，25 HotSpot可用-XX:+UseCompactObjectHeaders，不需实验解锁且产品化不等于默认。--enable-preview启用当前版本预览，--add-modules添加模块解析的根模块（也可用于正式java.sql），-XX:+UnlockExperimentalVMOptions允许设置HotSpot实验性选项（并非自动启用某具体特性）；三者不是与三种状态严格一一对应的通用开关。
3. Maven多模块隔离构建与依赖，JPMS隔离模块可读性/封装，独立进程或容器隔离运行环境；不一定需要JPMS、jlink或两套JDK安装。同一JDK25独立配置正式与预览编译、测试JVM及容器启动参数。避免父POM全局开启，开关本身并不必然生成65535。普通公共模块不得依赖含预览依赖的模块是建议的企业约束。专项审批需业务必要性、负责人、事前正式替代、复核与退出条件、灰度及回滚，保持安全补丁。检查实际交付JAR内已有.class，不重新编译来代替检查；jar tf/解压或直接读取class头部，javap -v观察major/minor，现代class major>=56且minor65535表明预览依赖；扫描全部相关class及传递/嵌套依赖（Spring Boot BOOT-INF/lib）、多版本JAR按部署目标审查。minor0不能排除孵化模块、实验参数或其他兼容问题。还需核实实际部署JDK、JVM参数、模块解析与回归；不把单一检查当全部证据。

官方依据（本次重新检索/打开）：[JVMS §4.1](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.1)、[javac](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javac.html)、[java](https://docs.oracle.com/en/java/javase/25/docs/specs/man/java.html)、[Preview Features](https://docs.oracle.com/en/java/javase/25/language/preview-language-vm-features.html)、[JDK23 release notes](https://www.oracle.com/java/technologies/javase/23-relnote-issues.html)、[JDK24重大变化](https://docs.oracle.com/en/java/javase/25/migrate/significant-changes-jdk-24.html)、[JDK25重大变化](https://docs.oracle.com/en/java/javase/25/migrate/significant-changes-jdk-25.html)、[JDK27重大变化](https://docs.oracle.com/en/java/javase/27/migrate/significant-changes-jdk-27-release.html)、[StructuredTaskScope](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/util/concurrent/StructuredTaskScope.html)、[Vector module](https://docs.oracle.com/en/java/javase/25/docs/api/jdk.incubator.vector/module-summary.html)。未重新逐条打开所有JEP原文；本次未运行新代码、扫描真实JAR或执行用户环境实验，保留1.5已有助手21实测。

## 补充验收题（已作答）

1. 普通classpath应用在JDK25同时使用StructuredTaskScope和Vector API。编译和运行各需要哪些参数？--add-modules是否仅可用于孵化模块？--enable-preview是否会自动启用Vector？-XX:+UnlockExperimentalVMOptions是否会自动开启所有实验性功能？
2. 某Spring Boot服务自身class均为69.0，最终JAR的BOOT-INF/lib中一个公共依赖含65.65535的class；目标运行环境为25。能否只检查业务源码/自己的class，或在25启用preview解决？如何检查真实交付产物、测试和容器启动配置？在引入预览前至少准备一项替代/退出措施。

仅复核参数职责和交付验证边界，其他已掌握知识不重考。评审结果见下文；用户实验独立保留待确认。

## 最终补充验收评审（2026-12-11）

形成性评分 8.5/10，通过；保留原选择题 8/8（100 分）、思考题 23/30，不合并成绩。

| 考察项 | 得分 | 评价 |
| --- | ---: | --- |
| 启用参数与使用边界 | 4.5/5 | 正确说明 StructuredTaskScope 编译/运行开启预览，Vector 编译/运行解析模块；add-modules 不限于孵化，preview 不自动解析 Vector，实验性解锁不自动启用具体功能。补充完整编译目标和模块名称。 |
| 企业交付产物验证 | 4/5 | 正确判断65.65535不能在25加载，知道扫描实际JAR或jar xf提取而非重编译；明确引入必要性、责任人、评审周期、退出条件、回滚及回归测试。测试JVM和Docker配置回答较笼统，需补充嵌套依赖、实际运行版本/参数及事前正式替代方案。 |
| 合计 | 8.5/10 | 理论综合验收通过。 |

### 工程细节补充

1. 普通classpath应用同时使用25的两项特性：JDK25 javac --release 25 --enable-preview --add-modules jdk.incubator.vector Demo.java；JDK25 java --enable-preview --add-modules jdk.incubator.vector Demo。命令假设有效源码与对应工具链。模块解析、preview和HotSpot实验性选项职责独立。
2. 对最终交付Spring Boot JAR执行jar tf、在独立临时目录jar xf，继续提取BOOT-INF/lib中的common-utils.jar并对实际.class用javap -v；可自动递归扫描相关嵌套JAR、直接/传递依赖及多版本条目（按目标部署审查）。major65/minor65535表示JDK21预览依赖，25启用预览也不能加载；实际加载时才会触发版本限制，不能仅凭存在即断言启动必然失败。应升级/更换依赖，或修改源码以25重新编译并验证；不能只重新打包或改Class版本号。minor0不是全部兼容性或特性成熟度证明。
3. 检查CI工具链、Maven Surefire/Failsafe测试JVM（需使用预览/孵化时分别配置对应参数）、集成测试及依赖加载；确认Docker实际运行时JDK25及启动命令、模块解析、预览开关，检查部署后真实进程，做功能、安全/兼容与性能回归。普通服务优先不含预览依赖；当前65.65535问题须先修复，不是补开关即可解决。
4. 引入前确定正式替代方案、负责人、必要性、评审周期、触发退出的条件、灰度与回滚路径；例如StructuredTaskScope预览发生变化/撤回时评估改用正式ExecutorService/Future等实现（需重新设计取消、异常、资源管理语义并回归），不将永久冻结旧安全补丁视为退出策略。

本次依据已归档参考答案及此前核验的[JVMS §4.1](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.1)、[javac](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javac.html)、[java](https://docs.oracle.com/en/java/javase/25/docs/specs/man/java.html)、[javap](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javap.html)、[Vector module](https://docs.oracle.com/en/java/javase/25/docs/api/jdk.incubator.vector/module-summary.html)评审，未新增联网核验、代码实测或真实业务JAR扫描。既有助手21实测保留，不视为用户实验。

第1.5节理论综合验收通过，无需再补答；工程实施细节在第20、23、28、41–44章继续巩固。用户文档核验与代码实验完整记录仍待确认，可进入1.6节。

## 验收清单

- [x] 选择题通过（8/8，100 分）。
- [x] 三道思考题已提交并评审（23/30）。
- [x] 补充理论验收通过（8.5/10）：参数职责与真实交付产物验证。
- [x] 理论综合验收通过。
- [ ] 用户文档核验及动手实验（现代实验可第 02 章补做）。
- [ ] 完整验收。

状态：理论综合验收通过；选择题8/8（100 分）、思考题23/30、补充验收8.5/10；可继续第1.6节。用户实验及完整验收待确认。本次依据已核验资料评审，未执行新增实验。既有助手环境 JDK21 实测记录保留，不视为用户实验完成。第 1.1–1.4 节验收状态不变。
