# 2.6 · 字节码版本兼容性

**Java 8 报错说只能识别到 52.0。给你一个 Class 文件，能在运行前找出它是 55.0 还是 61.0 吗？**

P0 · 建议 45 分钟。源码最低 Java 8，主实验使用完整 JDK 8、25，历史预览选做另需 21。Class 格式遵循 JVMS。JDK 9 正式提供多版本 JAR（JEP 238）和 javac 的 `--release`（JEP 247）。选做沿用 1.5 的 JDK 21 字符串模板预览（JEP 430），独立启用。

1. 从 [2.5 补充验收](../lesson02-05/assessment.md#final-review)里的主类加载失败出发，读[讲义第一段](theory.md#header)，先做[实验 A](experiments.md#first)。
2. 在实验 B 判断失败发生在何时，实验 C 解释同一个 JAR 为什么能包含两个版本的同名类。
3. 完成[独立练习](exercises.md)后再看[参考答案](solutions.md)。用[验收清单](assessment.md)核对个人进度。

[源码](examples/src/main/java/lab/VersionProbe.java) · [官方依据](references.md) · [学习进度](../../../docs/01-learning-progress.md) · [下一节 2.7 多模块学习仓库搭建](../../../docs/00-course-outline.md)
