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

<a id="experiment-a-result"></a>
## 2026-12-22 · 学员实验 A 通过

学员回传 javac 25.0.5.1 的三组输出和 `A checks=PASS`。目标 8 的三个过时警告未阻止本次编译。三份文件均以 `CA FE BA BE 00 00` 开头，javap 均显示 minor 0。

| 目标 | major 两字节 | javap 主版本 |
| --- | --- | ---: |
| 8 | 00 34 | 52 |
| 11 | 00 37 | 55 |
| 17 | 00 3D | 61 |

随堂观察题不计入正式理论成绩。

1. 正确识别前四个字节为固定的 Class 格式标记。
2. 正确列出 3 × 16 + 13。补全对应关系为 61 − 44 = 17。文件中 minor 在前、major 在后，版本写作 61.0。
3. 正确预测 Java 8 无法加载 55.0 的主类，进不了 main。实验 B 再核对实际异常名、版本上限和退出码。

<a id="experiment-b-result"></a>
## 2026-12-22 · 学员实验 B 通过

学员回传 `B checks=PASS`。Zulu 8u442 自带的 javac 生成 52.0，使用同一套 Java 8 启动并进入 main。下表为 javac 25.0.5.1 编译的三份产物，每行在两个 JVM 上运行同一份文件。成功项依次列出 `java.class.version` 和 `resource.version`。

| 编译目标 | Zulu 8u442 | Temurin 25.0.5.1 |
| --- | --- | --- |
| 8 | 52.0 / 52.0 | 69.0 / 52.0 |
| 11 | 加载 55.0 失败，退出码 1 | 69.0 / 55.0 |
| 17 | 加载 61.0 失败，退出码 1 | 69.0 / 61.0 |

三道随堂观察题均答对，不计入正式理论成绩。

1. 两次失败均为 `lab/VersionProbe` 的 `UnsupportedClassVersionError`，超出 Java 8 的 52.0 上限，未打印 `entered main`。错误中的 `"main"` 是线程名，栈中的 `checkAndLoadMain` 表明启动器正在检查并加载主类。
2. 正确区分运行时与文件。补充精确定义，`java.class.version` 表示该运行时识别的最新 Class 格式，`resource.version` 由[探针](examples/src/main/java/lab/VersionProbe.java)读取自身资源的文件头得到。
3. 正确判断 Java 25 运行旧格式时不会自动把原文件改成 69.0。固定 Java 25，三次读取的资源版本仍分别为 52.0、55.0、61.0。

## 学员验收清单

- [x] [A 实测与讲评](#experiment-a-result) 三组文件头与 javap 一致，已补充版本换算。
- [x] [B 实测与讲评](#experiment-b-result) 已核对运行矩阵，正确区分主类加载失败、运行时版本与资源版本。
- [ ] [C](experiments.md#jar) 核对两份同名类，解释选择规则。
- [ ] [四道理论题](exercises.md)独立作答并评阅，覆盖预览、异常与依赖修复。
- [ ] 理论验收通过。
- [ ] 完整验收通过。

下一步为[实验 C](experiments.md#jar)。预览实操选做，正式理论题待答。
