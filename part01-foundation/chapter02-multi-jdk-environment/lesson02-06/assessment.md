# 2.6 · 验收记录

## 2026-12-22 · 开课

[上节补充验收](../lesson02-05/assessment.md#final-review)已通过。保留两项训练重点，准确指出主类加载失败与 main 的先后顺序，并在修复后重新打包、检查和运行。2.4 三道思考题独立保留。

## 助手本机复现

macOS 15.8.1 arm64，Zulu 8u442、Temurin 21.0.13.1 和 25.0.5.1。使用[隔离脚本](examples/check.zsh)执行 all，结果为 `all checks=PASS`。源码与预览实验分别编译，未改变全局 JDK。

| 步骤 | 本机证据 |
| --- | --- |
| A | javac 25 三组头部均从 CA FE BA BE 00 00 开始，结尾分别为 00 34、00 37、00 3D。javap 对应 52.0、55.0、61.0。目标 8 有过时警告。 |
| B 基线 | javac 8 默认产物 52.0，Java 8 运行成功。 |
| B Java 8 | 52.0 进入 main。55.0、61.0 均报 lab/VersionProbe 的 UnsupportedClassVersionError，上限 52.0，退出码 1，无 entered main。 |
| B Java 25 | 三次均进入 main，运行时属性都为 69.0，对应资源依次为 52.0、55.0、61.0。 |
| C | 同一 JAR 有 Multi-Release: true 和两份同名类。Java 8 的运行时与资源为 52.0 / 52.0，Java 25 为 69.0 / 61.0。 |
| 选做 | 21 编译预览样例，头部后四字节 FF FF 00 41。21 默认退出 1，启用预览输出 Hello, Java!，25 启用预览仍退出 1。两次失败均为 UnsupportedClassVersionError。 |

11 和 17 是编译目标，未在 Java 11、17 上运行。未运行 CI 或真实业务项目。以上结果不计为学员实操或得分。

## 学员验收清单

- [ ] [A](experiments.md#first) 核对三组文件头与 javap，说明字段顺序和十六进制换算。
- [ ] [B](experiments.md#runtime) 核对运行矩阵，说明失败时机、运行时版本和资源版本。
- [ ] [C](experiments.md#jar) 核对两份同名类，解释选择规则。
- [ ] [四道理论题](exercises.md)独立作答并评阅，覆盖预览、异常与依赖修复。
- [ ] 理论验收通过。
- [ ] 完整验收通过。

当前从 A 开始。预览实操选做，未收到学员实验结果或作答。
