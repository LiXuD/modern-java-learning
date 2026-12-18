# 2.4 验收
2026-12-18 已讲授。2.3 实操与理论已通过，沿用全局 Zulu 8。示例及预期已归档，本机实测按下文分步记录。
- [x] A 独立核对 Maven 25 与本机 javac 21
- [x] B 同次 Maven 25 构建确用 21 Toolchain，产物为 Class 52.0
- [ ] C 实际 Java 8 启动探针、空映射失败、原环境未变
- [ ] 思考题与完整验收


<a id="a-local-baseline"></a>
## 2026-12-18 A：本机基线通过

独立终端的 jenv 全局版本为 Zulu 8u442。单次指定 Temurin 25 的 JAVA_HOME 后，Homebrew Maven 3.9.15 报告 Java 25.0.5.1、Eclipse Adoptium、aarch64。直接执行 Temurin 21 的 javac 报告 21.0.13.1。以上分别确认环境基线、Maven 启动 JVM 和候选工具可用，不证明 Maven 已选择 21 Toolchain；副本构建与产物尚未验证。未记录本机个人路径。


<a id="b-partial"></a>
## 2026-12-18 B：已收到 Maven JVM 与 Class 版本

用户回传 Maven 3.9.15 报告 Java 25.0.5.1（Temurin、aarch64），以及 javap 的 minor 0 / major 52。已核对 Maven 运行时和被检查的 Class 格式；此时仅凭 Class 52.0 不能推定 javac。随后收到完整编译日志，见下。


<a id="b-local-result"></a>
## 2026-12-18 B：Maven 25 / javac 21 / Class 52.0 实测通过

同一次构建的 `-V` 报告 Maven 3.9.15 和 Temurin 25.0.5.1；Toolchains Plugin 3.2.0 匹配 `[21,22)`，Compiler Plugin 3.13.0 的 Toolchain 行确认采用相同的 Temurin 21 路径（独立 javac 版本 21.0.13.1）。日志明确出现 `javac [forked debug release 8]`，重编 1 个源文件并 BUILD SUCCESS。随后检查 `target/classes` 产物为 minor 0、major 52。本轮只运行 clean compile，不声称测试已经在 Java 8 执行。下一步实际 Java 8 运行探针与无匹配工具链对照。
