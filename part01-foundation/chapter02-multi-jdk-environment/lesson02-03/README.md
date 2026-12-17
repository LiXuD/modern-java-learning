# 2.3 IDEA 多 SDK 配置

| 项目 | 内容 |
| --- | --- |
| 优先级 | P0 |
| 建议时间 | 60–90分钟，排障另计 |
| 版本 | JDK8/21/25；IntelliJ IDEA 2026.1（IU-261.22158.277） |
| JEP/API | 工具环境配置，无新增JEP/API |
| 官方资料核对 | 2026-12-16 |
| 状态 | A、B 已通过，下一步 C1，理论与完整验收待完成 |

[理论](theory.md) · [实验](experiments.md) · [练习](exercises.md) · [参考答案](solutions.md) · [官方资料](references.md) · [验收](assessment.md)

**本次动手入口**　已核对[项目及随堂题](assessment.md#project-verified)，现在做[实验 C1](experiments.md#module-setup)。请先区分三件事：macOS 已安装哪些 JDK，IDEA 已登记哪些 SDK，当前项目实际选了哪一个。能在候选列表里看到一个 JDK，还不能证明项目已经用了它。

2.1、2.2核心范围完整通过；保留全局Zulu8及export。先读取About、已注册SDK和终端基线；再注册已有真实JDK，建立隔离的原生IntelliJ构建项目，验证项目/模块SDK、Language Level、目标字节码和运行JRE；另建独立Maven实验项目，比较Runner与Importer。源代码位于[示例](examples/maven-runner/src/main/java/lab/SdkProbe.java)，[独立POM](examples/maven-runner/pom.xml)不纳入根构建。IDE自身JBR保持默认，不改真实项目、全局Importer、根POM或.java-version。2.4学习Toolchains，2.5学习release，2.6学习字节码兼容性，2.7再搭建多模块学习仓库。第一章遗留及原延期事项保留。
