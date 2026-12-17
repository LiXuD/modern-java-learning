# 2.3 IDEA 多 SDK 配置

| 项目 | 内容 |
| --- | --- |
| 优先级 | P0 |
| 建议时间 | 60–90分钟，排障另计 |
| 版本 | JDK8/21/25；IntelliJ IDEA 2026.1（IU-261.22158.277） |
| JEP/API | JEP 247、269，List.of（Java 9 正式）与 String.strip（Java 11 正式）兼容性对照 |
| 官方资料核对 | 2026-12-17 |
| 状态 | A、B、C1 已通过，C2-2 已开始，待验首个固定 Application 配置，理论与完整验收待完成 |

[理论](theory.md) · [实验](experiments.md) · [练习](exercises.md) · [参考答案](solutions.md) · [官方资料](references.md) · [验收](assessment.md)

**本次动手入口**　已核对[重编译后的三份产物](assessment.md#class-check)。参阅[源码根与包名](experiments.md#probe-layout)，现在只做[创建并验证 legacy8-JDK8](experiments.md#legacy8-jdk8)。

2.1、2.2核心范围完整通过；保留全局Zulu8及export。先读取About、已注册SDK和终端基线；再注册已有真实JDK，建立隔离的原生IntelliJ构建项目，验证项目/模块SDK、Language Level、目标字节码和运行JRE；另建独立Maven实验项目，比较Runner与Importer。源代码位于[示例](examples/maven-runner/src/main/java/lab/SdkProbe.java)，[独立POM](examples/maven-runner/pom.xml)不纳入根构建。IDE自身JBR保持默认，不改真实项目、全局Importer、根POM或.java-version。2.4学习Toolchains，2.5学习release，2.6学习字节码兼容性，2.7再搭建多模块学习仓库。第一章遗留及原延期事项保留。
