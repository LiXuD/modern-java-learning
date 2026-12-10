# 动手实验

所有命令从仓库根目录执行（macOS/Linux）；JDK21、JDK25 为实际安装路径变量，Windows 替换路径和命令。先确认 java/javac -version。不要修改生产环境，不将预览参数加入全局构建。用户可在第02章补做。以下区分教学环境实测与预期。

## 1. JDK8 基线与25预览

```sh
mkdir -p out8 out25
javac --release 8 -d out8 part01-foundation/chapter01-java-evolution/lesson01-05/examples/LegacyRangeCheck.java
java -cp out8 LegacyRangeCheck
"$JDK25/bin/javac" --release 25 -d out25 preview-lab/jdk25/lesson01-05/PrimitivePatternDemo.java
"$JDK25/bin/javac" --release 25 --enable-preview -Xlint:preview -d out25 preview-lab/jdk25/lesson01-05/PrimitivePatternDemo.java
"$JDK25/bin/java" --enable-preview -cp out25 PrimitivePatternDemo
"$JDK25/bin/javap" -v -classpath out25 PrimitivePatternDemo
"$JDK25/bin/java" -cp out25 PrimitivePatternDemo
```

首条 javac 需使用支持 release8 的现代编译器；真实 JDK8 改用 javac -d out8。预期传统输出100；未开启预览的25编译失败；开启后成功，运行输出100，major69/minor65535；未开启预览运行失败。将 value 改128复测，预期不输出。此组未实测。

## 2. JDK21 历史预览：实测
```sh
mkdir -p out21
"$JDK21/bin/javac" --release 21 -d out21 preview-lab/jdk21/lesson01-05/Template21.java
"$JDK21/bin/javac" --release 21 --enable-preview -d out21 preview-lab/jdk21/lesson01-05/Template21.java
"$JDK21/bin/java" --enable-preview -cp out21 Template21
"$JDK21/bin/javap" -v -classpath out21 Template21
"$JDK21/bin/java" -cp out21 Template21
```

教学环境 Debian OpenJDK 21.0.12.1+1-1-deb13u1-Debian，64-bit，javac 21.0.12.1，2026-12-10，临时独立目录执行同源码同参数：首条编译退出1（预览默认禁用）；第二条成功并提示预览；运行输出 Hello, Java!；javap minor65535、major65；未启用运行退出1（UnsupportedClassVersionError）。以下为未实测的跨版本对照，预计均失败：
```sh
"$JDK25/bin/java" --enable-preview -cp out21 Template21
"$JDK25/bin/javac" --release 21 --enable-preview -d out25 preview-lab/jdk21/lesson01-05/Template21.java
"$JDK25/bin/javac" --release 25 --enable-preview -d out25 preview-lab/jdk21/lesson01-05/Template21.java
```
第一条旧预览 class 不允许跨功能版本；第二条不允许启用历史 preview；第三条旧模板设计已撤回。不要使用失败编译留下的旧 class 误判；独立输出目录。

## 3. 开启预览不等于每个 Class 依赖预览
```sh
"$JDK21/bin/javac" --release 21 --enable-preview -d out21 part01-foundation/chapter01-java-evolution/lesson01-05/examples/PermanentDemo.java
"$JDK21/bin/javap" -v -classpath out21 PermanentDemo
"$JDK21/bin/java" -cp out21 PermanentDemo
```
同一21教学环境已实测：major65/minor0、无预览参数正常输出 D001。Record 已在16正式。

## 4. Vector API 孵化模块
```sh
"$JDK21/bin/javac" --add-modules jdk.incubator.vector -d out21 preview-lab/jdk21/lesson01-05/VectorDemo.java
"$JDK21/bin/java" --add-modules jdk.incubator.vector -cp out21 VectorDemo
"$JDK21/bin/java" -cp out21 VectorDemo
"$JDK25/bin/javac" --add-modules jdk.incubator.vector -d out25 preview-lab/jdk25/lesson01-05/VectorDemo.java
"$JDK25/bin/java" --add-modules jdk.incubator.vector -cp out25 VectorDemo
```
21已实测：编译/运行孵化模块警告；输出 [11, 22, 33, 44]；运行不加模块退出1、NoClassDefFoundError。25为预期，未实测。未进行 SIMD 性能测试，不推断加速。

## 5. 实验性 JVM 参数（可选）
使用对应 HotSpot 发行版：
```sh
"$JDK24/bin/java" -XX:+UnlockExperimentalVMOptions -XX:+UseCompactObjectHeaders -version
"$JDK25/bin/java" -XX:+UseCompactObjectHeaders -version
```
未实测；具体参数与平台看官方文档。不强制安装24。

## 6. 企业场景评估
选择一个25正式特性、一个25预览、一个孵化，记录官方依据、版本、参数、兼容风险、替代方案和生产决策；模拟跨版本升级，记录构建/测试/容器、重新编译与回滚。用户实验仍待确认；以上21测试是助手环境，不是用户实验。
