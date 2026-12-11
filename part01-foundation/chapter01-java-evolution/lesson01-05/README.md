# 1.5 预览与孵化机制

| 元数据 | 内容 |
| --- | --- |
| 优先级 | P0 |
| 建议时间 | 60–90 分钟 |
| 版本 | 8–27，主要25，历史21 |
| JEP | 11、12；代表 430/459、507、508、505、506、450/519 |
| 核对日期 | 2026-12-10 |
| 状态 | 已讲授、已归档；选择题通过（8/8，100 分）；思考题23/30已评审；补充验收8.5/10通过；理论综合验收通过，用户实验待确认 |

## 学习顺序
1. [理论](theory.md)
2. [实验及实测范围](experiments.md)：[JDK8基线](examples/LegacyRangeCheck.java)、[正式Record](examples/PermanentDemo.java)、[隔离21实验](../../../preview-lab/jdk21/lesson01-05/README.md)、[隔离25实验](../../../preview-lab/jdk25/lesson01-05/README.md)
3. [练习](exercises.md)
4. [参考答案](solutions.md)
5. [官方资料](references.md)
6. [学习验收记录](assessment.md)

## 验收
- [x] 基本区分特性成熟度及 GA/LTS/Delivered（选择题及思考题）。
- [x] 理解编译和运行预览参数及同版本工具链（具体工程配置待实践）。
- [x] 解释 major/minor65535 与跨版本限制。
- [x] 区分孵化模块解析、预览及实验 VM 参数（补充验收通过）。
- [x] 基本掌握 Record、String Templates、Vector、Structured Concurrency 等演进。
- [x] 制定生产使用、隔离、升级及退出策略（补充验收通过，实际JAR与部署验证细节待实践）。
- [ ] 完成文档核验与用户实验（现代实验可第02章补做）。
- [x] 选择题至少7/8正确（8/8，100 分）。
- [x] 三道思考题已提交并评审（23/30）。
- [x] 补充理论验收通过（8.5/10），见 assessment.md。
- [x] 理论综合验收通过。
- [ ] 完整验收（用户实验待确认）。

理论学习可继续下一节1.6 JDK发行版及授权区别。[学习进度](../../../docs/01-learning-progress.md)。
