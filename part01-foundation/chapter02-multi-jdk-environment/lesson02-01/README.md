# 2.1 JDK 8、11、17、21、25、27 环境管理

| 项目 | 内容 |
| --- | --- |
| 优先级 | P0 |
| 学习时间 | 建议60–90分钟，安装排障另计 |
| 版本 | 8/11/17/21/25/27 |
| 特性/JEP | 环境管理，无新增功能JEP或API；普通Class版本依据JVMS §4.1 |
| 核对日期 | 2026-12-14 |
| 状态 | 已讲授并归档实践指南；用户本机盘点通过，原生Zulu8保留；jenv健康检查通过；Temurin21/25工具链与JEP493实验通过，jenv注册成功，实验思考题29/30与JdkProbe实测通过，临时选择通过，理论及核心实践完整验收通过（11/17/27按需延期） |

## 学习顺序
1. [理论与安装指南](theory.md)
2. [分步实验](experiments.md)、[JdkProbe.java](examples/JdkProbe.java)
3. [第一章遗留实验补做计划](chapter01-backlog.md)
4. [练习](exercises.md)
5. [参考答案](solutions.md)
6. [官方资料](references.md)
7. [实践验收记录](assessment.md)

本节以 macOS Apple Silicon + zsh + Homebrew 为示例，不公开用户个人路径或机器详情。保留原JDK及全局配置，优先原生ARM64。JDK8若已有可用版本则保留；没有时推荐原生Zulu8；Temurin8 cask为Intel构建，需Rosetta，使用前由用户决定。其余Temurin。主环境25，优先8/21/25，11/17/27按需补齐。安装与全局/项目版本选择独立，2.2再学习JAVA_HOME/PATH，2.3 IDEA，2.4 Maven Toolchains。

下一节：2.2 JAVA_HOME 与版本切换。[进度](../../../docs/01-learning-progress.md)。
