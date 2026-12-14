# 第一章遗留实验补做计划（2026-12-14）

第一章理论6/6，完整0/6。以下来自既有实验文件和验收记录，未变更原成绩。本节先建立工具链及Probe，随后在2.2–2.7间逐项补做；不强制一次完成或将助手实测算用户实测。各节原实验步骤为准。

| 原小节 | 待完成实验 | 所需环境/安排 |
| --- | --- | --- |
| [1.1](../../chapter01-java-evolution/lesson01-01/experiments.md) | JavaEnvironment、RuntimeStructure、Hello jlink、Class与release（25 jlink链接/启动已部分实测，模块列表、Hello、镜像体积待补） | 8/25；2.1 JdkProbe已提供环境身份、java.home结构、Class版本及8→25运行部分证据；原程序、jlink余项与release仍待补 |
| [1.2](../../chapter01-java-evolution/lesson01-02/experiments.md) | JdkIdentity、同主版本不同发行版运行、授权判断（2.1已实测Zulu8/Temurin21/25身份属性，不能代替同主版本对照） | 8或25；同主版本额外发行版按需（如25另一发行版），不把8 Zulu vs 25 Temurin视作同版对照 |
| [1.3](../../chapter01-java-evolution/lesson01-03/experiments.md) | LegacyVersion、ModernVersion及版本比较、生命周期评估 | 8/25；环境就绪后 |
| [1.4](../../chapter01-java-evolution/lesson01-04/experiments.md) | 重载/旧代码、Record release11/16、Stream契约、字符串拼接javap | 8/25；2.5/2.6后，真实JDK8对照 |
| [1.5](../../chapter01-java-evolution/lesson01-05/experiments.md) | 8基线、25基本类型模式、21模板、普通Record、Vector、跨版本预览；24实验VM选项可选；企业场景评估 | 8/21/25；2.6后，preview-lab独立，历史24不强制装 |
| [1.6](../../chapter01-java-evolution/lesson01-06/experiments.md) | DistributionProbe、同版本跨发行版对照、许可/来源核验、选型迁移（2.1已实测身份信息，冒烟专用断言等仍待验证） | 8/25及按需另一25；2.1后逐项 |
| 1.6 Docker专项 | 更换运行基础镜像、重建/测试/部署、进程核查 | 原约定23.5学习后补验收，不阻塞当前基础进度 |

验收证据：实际工具链/发行商/架构、执行命令、返回结果及异常、对应源码和class版本、实际结论/边界。授权模拟可用虚构资料，公开仓库不得保存生产或个人敏感路径、凭据。实验未执行继续标记待确认。
