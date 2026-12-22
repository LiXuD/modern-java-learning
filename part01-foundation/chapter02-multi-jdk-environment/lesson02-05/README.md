# 2.5 · `--release` 编译参数

**同一行 `buffer.flip();`，同样的 Class 52.0，为什么一份能在 Java 8 运行，另一份却找不到方法？**

P0 · 约 40 分钟 · JDK 8 基线，JDK 25 主实验，21 对照。`javac --release` 由 JEP 247 在 JDK 9 正式交付，无需预览开关。先用 [2.4 的构建](../lesson02-04/assessment.md#b-local-result)区分编译器和目标平台，再通过下面的案例学习如何核验目标平台。

1. 阅读 [讲义](theory.md)，解释三种编译方式分别限制了什么。
2. 打开 [实验 A](experiments.md#first)，先预测，再观察两份 Class 的方法描述符。随后做 B、C。
3. 独立回答 [练习](exercises.md)，再对照 [答案](solutions.md)。[验收记录](assessment.md)区分本机复现与个人作答。

**2026-12-22 完整验收通过。** 正式四题首次 29/40，[综合补充验收](assessment.md#final-review) 8.5/10。

[官方依据](references.md) · [下一节 2.6 的位置](../../../docs/00-course-outline.md) · [学习进度](../../../docs/01-learning-progress.md)
