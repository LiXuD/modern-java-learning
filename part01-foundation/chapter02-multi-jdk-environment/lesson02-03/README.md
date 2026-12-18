# 2.3 IDEA 多 SDK 配置

| 项目 | 内容 |
| --- | --- |
| 优先级 | P0 |
| 建议时间 | 60–90分钟，排障另计 |
| 版本 | JDK8/21/25；IntelliJ IDEA 2026.1（IU-261.22158.277） |
| JEP/API | JEP 247、269，List.of（Java 9 正式）与 String.strip（Java 11 正式）兼容性对照 |
| 官方资料核对 | 2026-12-17 |
| 状态 | 完整验收通过：A–E 实操通过，首次 32/40，补充理论通过 |

[理论](theory.md) · [实验](experiments.md) · [练习](exercises.md) · [参考答案](solutions.md) · [官方资料](references.md) · [验收](assessment.md)

**当前进度**　[Application 与终端对照](assessment.md#c2-terminal-result)、[Maven Runner 对照](assessment.md#d4-runner8-result)及[独立终端复核](assessment.md#e-shell-result)已取证；Runner 已恢复，[理论与完整验收](assessment.md#section-complete)已通过。下一节：2.4 Maven Toolchains。

2.1、2.2核心范围完整通过；保留全局Zulu8及export。先读取About、已注册SDK和终端基线；再注册已有真实JDK，建立隔离的原生IntelliJ构建项目，验证项目/模块SDK、Language Level、目标字节码和运行JRE；另建独立Maven实验项目，比较Runner与Importer。源代码位于[示例](examples/maven-runner/src/main/java/lab/SdkProbe.java)，[独立POM](examples/maven-runner/pom.xml)不纳入根构建。IDE自身JBR保持默认，不改真实项目、全局Importer、根POM或.java-version。2.4学习Toolchains，2.5学习release，2.6学习字节码兼容性，2.7再搭建多模块学习仓库。第一章遗留及原延期事项保留。
