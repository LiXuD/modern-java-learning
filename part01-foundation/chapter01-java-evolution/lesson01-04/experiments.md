# 动手实验

在本节目录执行，macOS/Linux 命令，Windows 使用对应路径。实验 1 可用 JDK8；实验 2/3 需现代 JDK（建议25）；实验4需要8和25。现代环境可第02章补做。输出均为预期，未实际编译运行。先检查 java/javac 版本。

## 1. JLS 重载与旧代码

```sh
mkdir -p out8
javac -encoding UTF-8 -d out8 examples/OverloadDemo.java examples/LegacyDeviceDemo.java examples/LegacyStreamDemo.java
java -cp out8 OverloadDemo
java -cp out8 LegacyDeviceDemo
java -cp out8 LegacyStreamDemo
```

预期 String；D001、服务器、true（equals）；[Java, Spring, MyBatis]。查 JLS 15.12.2.5。

## 2. Record

查 359/384/395 与官方语言变化表，记录状态；查 JLS 8.10、JVMS 4.7.30、Record API。
```sh
mkdir -p out16 out11
javac -encoding UTF-8 --release 16 -d out16 examples/DeviceRecordDemo.java
java -cp out16 DeviceRecordDemo
javap -v -classpath out16 'DeviceRecordDemo$Device'
javac -encoding UTF-8 --release 11 -d out11 examples/DeviceRecordDemo.java
```
前三个操作预期 D001、服务器、true（isRecord），major 60、父类 java.lang.Record、Record 属性；最后预期失败。具体诊断随编译器变化。

## 3. API 契约
```sh
javac --release 16 -d out16 examples/StreamContractDemo.java
java -cp out16 StreamContractDemo
javac --release 11 -d out11 examples/StreamContractDemo.java
```
预期 [Java, Spring]、UnsupportedOperationException、[Java, Spring, MyBatis]。最后一条预期失败。查 Stream.toList、Collectors.toList 及 toCollection 的文档。

## 4. 编译产物
使用实际安装目录设置 JDK8、JDK25 变量，不修改全局环境：
```sh
mkdir -p out8 out25
"$JDK8/bin/javac" -d out8 examples/ConcatDemo.java
"$JDK25/bin/javac" -d out25 examples/ConcatDemo.java
"$JDK8/bin/java" -cp out8 ConcatDemo
"$JDK25/bin/java" -cp out25 ConcatDemo
"$JDK25/bin/javap" -c -v -classpath out8 ConcatDemo
"$JDK25/bin/javap" -c -v -classpath out25 ConcatDemo
```
预期输出均为 Java:25。典型旧字节码含 StringBuilder，现代默认目标含 invokedynamic、BootstrapMethods、StringConcatFactory；major 分别 52、69。实际结果随编译器/选项变化，不能据此测性能。

## 5. 核验记录
| 主张 | 版本/状态 | 官方链接及章节 | 实验结果 | 限制 |
| --- | --- | --- | --- | --- |
| Record 正式版本 | 待填 | 待填 | 待填 | 待填 |
| Stream.toList 可修改性 | 待填 | 待填 | 待填 | 待填 |
| 字符串拼接实现 | 待填 | 待填 | 待填 | 待填 |

可先完成文档查证，实验待现代环境就绪补做；只反馈非敏感输出。
