# 2.2 JAVA_HOME 与版本切换

| 项目 | 内容 |
| --- | --- |
| 优先级 | P0 |
| 建议时间 | 60–90分钟，排障另计 |
| 版本 | JDK8/21/25；通用Shell环境管理 |
| JEP/API状态 | 无新增功能JEP/API，工具配置不属于Java SE语言特性 |
| 核对日期 | 2026-12-14 |
| 状态 | 已讲授、归档；A/B/C/D核心实验及E选做实测通过；F选做未验证；思考题32/40、补充8/10，理论及核心完整验收通过 |

[理论](theory.md) · [分步实验](experiments.md) · [练习](exercises.md) · [答案](solutions.md) · [官方资料](references.md) · [验收](assessment.md)

上一节已验证Zulu8、Temurin21/25及jenv0.5.5；全局8保留。先做只读基线，再验证Maven显式JAVA_HOME、启用export并新开终端、临时目录local/shell优先级和恢复。默认不修改现有项目的版本文件或Shell启动文件，不提交根目录.java-version；用户确认后才应用到实际项目。第一章遗留实验与11/17/27按需补齐安排不变。下一节2.3 IDEA 多 SDK 配置。
