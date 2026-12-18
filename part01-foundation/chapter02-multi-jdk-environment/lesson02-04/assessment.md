# 2.4 验收
2026-12-18 已讲授。2.3 实操与理论已通过，沿用全局 Zulu 8。示例及预期已归档，本机实测按下文分步记录。
- [x] A 独立核对 Maven 25 与本机 javac 21
- [x] B 同次 Maven 25 构建确用 21 Toolchain，产物为 Class 52.0
- [x] C 助手本机复核通过，实际 Java 8 启动探针、空映射失败、原环境未变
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

<a id="c-local-result"></a>
## 2026-12-18 C · Java 8 运行与空映射对照通过

助手在学习用 Mac 的独立临时目录重新编译。原实验的 POM、源码、空映射与仓库一致。使用 Maven 3.9.15 离线编译，JVM 为 Temurin 25.0.5.1，Compiler Plugin 选中 Temurin 21.0.13.1，日志显示 `forked debug release 8`。产物 52.0 与 B 保留的 Class 用 `cmp` 比较完全一致。用 Zulu 8 的绝对路径运行副本，退出码 0。

```text
java.version=1.8.0_442
probe=PASS
```

同一 Maven JVM 下将用户与全局工具链映射都指定为空，离线 validate 退出码 1，出现 `No toolchain found for type jdk` 和 `[21,22)` 的匹配失败信息。验证了显式工具链要求会阻止该构建继续。独立交互登录 zsh 中，jenv 全局仍为 Zulu 8，java 为 1.8.0_442，JAVA_HOME 下的 java 与 jenv 选择一致。另测非交互登录 shell 的 java 为 25，不能用 jenv 版本名推断进程 JVM。未修改原工程、全局映射或 shell 配置。

A、B 为既有记录，C 为助手复核。未运行 Surefire 或 CI。学员的[三道思考题](exercises.md)、理论与完整验收仍待完成。
