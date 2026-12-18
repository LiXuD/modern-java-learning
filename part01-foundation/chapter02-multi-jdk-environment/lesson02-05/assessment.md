# 2.5 验收记录

2026-12-18 · 已开讲，讲义与实验已提供。下列结果来自助手在学习用 Mac 上的实测。学员尚未提交本节答案或个人实验记录。

## 实验复核

macOS arm64，Zulu 8u442，Temurin 21.0.13.1、25.0.5.1。分别以 25 和 21 作为现代编译器运行 [verify.zsh](examples/verify.zsh)，两次均输出 `checks=PASS`。使用临时目录，未更改全局配置。

| FlipProbe 编译方式 | Class | 调用点的返回描述符 | Zulu 8 运行 |
| --- | --- | --- | --- |
| Zulu 8 原生 | 52.0 | `Ljava/nio/Buffer;` | `value=42` |
| 21 或 25，`-source 8 -target 8` | 52.0 | `Ljava/nio/ByteBuffer;` | `NoSuchMethodError: java.nio.ByteBuffer.flip()Ljava/nio/ByteBuffer;` |
| 21 或 25，`--release 8` | 52.0 | `Ljava/nio/Buffer;` | `value=42` |

两次仅指定 source/target 的产物在各自的现代 JVM 上均打印 42。编译器对旧目标发出警告，单独使用 source/target 时还警告引导类路径未配置。两套现代编译器对 StripProbe 在 release 8 下均报 `cant.resolve.location.args`，指向 strip。改用 release 11 后编译成功，在对应的 21/25 上均输出 `Java`。未在 JDK 11、CI 或业务应用上运行。

## 学员验收

- [ ] [实验 A](experiments.md#first) 提交两组版本与 flip 调用行，读出返回类型。
- [ ] 实验 B、C 分别解释运行失败、编译失败与有效对照。
- [ ] [独立作答](exercises.md)，能区分编译器、语法、Class 格式和平台 API。
- [ ] 能为最低运行环境是 Java 8 的应用设计依赖检查和运行测试。
- [ ] 理论验收通过。
- [ ] 完整验收通过。

上节仍待 [2.4 三道思考题](../lesson02-04/exercises.md)，两节分别记录。
