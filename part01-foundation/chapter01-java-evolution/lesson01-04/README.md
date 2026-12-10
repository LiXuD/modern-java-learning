# 1.4 JEP、JSR、JLS、JVMS

| 元数据 | 内容 |
| --- | --- |
| 优先级 | P0 |
| 建议时间 | 60–90 分钟 |
| 版本范围 | JDK8–25 |
| 代表 JEP | 280、359、384、395 |
| 核对日期 | 2026-12-09 |
| 状态 | 已讲授、已归档；选择题通过（7/8，87.5 分）；思考题14/30已评审；首次补充验收8/10；最终补充验收10/10；理论综合验收通过，实验待确认 |

## 学习顺序
1. [理论](theory.md)
2. [实验](experiments.md)：[重载](examples/OverloadDemo.java)、[旧 Device](examples/LegacyDeviceDemo.java)、[Record](examples/DeviceRecordDemo.java)、[旧 Stream](examples/LegacyStreamDemo.java)、[Stream 契约](examples/StreamContractDemo.java)、[拼接](examples/ConcatDemo.java)
3. [练习](exercises.md)
4. [参考答案](solutions.md)
5. [官方资料](references.md)
6. [学习验收记录](assessment.md)

## 验收
- [x] 区分 JEP/JSR 与 JLS/JVMS/API 基本职责（JCP/RI/TCK 后续复习）。
- [x] 区分 JEP 流程状态与特性成熟度（选择题）。
- [x] 核对 Record 版本及规范（编译阶段细节已纠偏）。
- [x] 理解 Stream.toList 与 Collectors.toList 的契约（最终复核通过）。
- [x] 区分字符串拼接规范、编译产物与实际性能（工具术语已纠偏）。
- [ ] 文档核验与代码实验（现代实验可第02章补做）。
- [x] 选择题至少 7/8 正确（7/8，87.5 分）。
- [x] 第5题错题复核通过：JLS 与 JVMS 的边界及 Record 属性。
- [x] 三道思考题已提交并评审（14/30）。
- [x] 首次补充理论验收已评审（8/10）。
- [x] 最后补充验收通过（10/10）：Collectors.toList 契约，见 assessment.md。
- [x] 理论综合验收通过。
- [ ] 完整验收（实验待确认）。

理论学习可继续下一节 1.5 预览与孵化机制。[学习进度](../../../docs/01-learning-progress.md)。
