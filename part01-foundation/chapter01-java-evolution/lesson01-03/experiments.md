# 实验：版本识别、比较与升级计划

环境：JDK 8 已有环境即可运行实验 1，实验 2 需要 JDK 10+（建议 25，在第 02 章可补做）；实验 3 不需要安装新 JDK。命令以 macOS/Linux 为例；Windows 替换路径和 exe。仅修改当前 shell，不更改公司生产环境。以下为预期结果，未实际编译/运行。

## 实验 1：旧新版本识别

```sh
java -version
javac -version
mkdir -p out8
javac -d out8 examples/LegacyVersion.java
java -cp out8 LegacyVersion
```

JDK 8 预期 specification=1.8、feature=8、java.version=1.8.0_XXX；java.version.date 可能未提供。若以 JDK 25 运行则 specification=25、feature=25；检查实际 vendor 与 runtime。不要提交含个人路径或企业信息的完整输出。

## 实验 2：现代版本 API

使用 JDK 25（至少 10）并确认 java/javac 一致：
```sh
mkdir -p out
javac -d out examples/ModernVersion.java
java -cp out ModernVersion
java -cp out ModernVersion 21.0.13 25.0.5.1 28-ea+10 1.8.0_381
```

预期样例 25.0.5.1：feature=25，interim=0，update=5，patch=1；28-ea+10：feature=28，pre=ea，build=10；旧格式应被 parse 拒绝。字典序判断 21.0.9 > 21.0.13 为 true，结构化版本 21.0.9 < 21.0.13 为 true。running 行依赖实际安装包。不要在 JDK 8 编译 ModernVersion；Runtime.Version 类型自 9，所用方法自 10。

## 实验 3：模拟企业生命周期评估

查看官方支持路线图、当前发布说明及许可证，选两个 JDK 21/25 发行版，记录完整版本、GA/EA、支持截止（注明指标）、授权、当前安全基线、更新来源。提出主版本迁移时间及补丁策略，不把 Oracle 支持期套用其他发行版。

| 字段 | 当前 JDK | 候选 JDK |
| --- | --- | --- |
| 发行商和完整版本 | 待填 | 待填 |
| 支持类型、截止日期及来源 | 待填 | 待填 |
| 许可、用途及合同 | 待填 | 待填 |
| 最近安全更新与公告 | 待填 | 待填 |
| 框架支持、测试及回滚 | 待填 | 待填 |

完成后反馈实验 1 的版本信息及实验 3 判断；实验 2 可第 02 章补做。
