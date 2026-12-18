# 隔离实验：Maven 25 / javac 21 / target 8
全程不修改 ~/.m2/toolchains.xml、真实项目、IDEA 或 jenv 全局设置。文件在学习仓库的本节 examples/toolchain-lab；B 开始前复制到仓库外的全新目录，在副本 POM 同级执行。首次下载插件可能需要联网，保留错误，不修改镜像。

## A. 只读盘点
```zsh
cd ~
jenv version
JAVA_HOME=/Library/Java/JavaVirtualMachines/temurin-25.jdk/Contents/Home /opt/homebrew/bin/mvn -version
/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home/bin/javac -version
```
预期全局仍是 Zulu 8、Maven JVM 为 Temurin 25、独立 javac 为 Temurin 21。路径以实际安装为准。最后一行不是 Maven 对编译器选择的证明。

<a id="b-toolchain-build"></a>
## B. 指定临时映射，观察同一次构建
在副本 POM 同级：复制 toolchains.example.xml 为 toolchains.lab.xml，替换其 JDK21 路径为本机已验证的 JDK 根目录（macOS 到 Contents/Home，不包含 bin）。令 J25 和 J21 为本机两个已验证路径。empty-toolchains.xml 是独立的空映射，用于本次不读取默认的全局映射。
```zsh
J25=/Library/Java/JavaVirtualMachines/temurin-25.jdk/Contents/Home
J21=/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home
JAVA_HOME="$J25" /opt/homebrew/bin/mvn -V -t toolchains.lab.xml -gt empty-toolchains.xml clean compile
"$J21/bin/javac" -version
"$J25/bin/javap" -verbose target/classes/lab/ToolchainProbe.class | grep -E 'minor version|major version'
```
预期：同一次 Maven 运行报告 Java 25，找到 [21,22) 的配置，Compiler Plugin 明确使用匹配的 21 JDK 路径，构建成功；显示 release 8（不同版本日志格式可能不同），产物 minor 0、major 52。可增加 -X 查看编译器路径，分享日志前只保留必要行。先验证路径，不能把 XML 中的版本标签当作实际编译器版本。

<a id="c-runtime-check"></a>
## C. 失败对照与真实 Java 8 验证
先用本机 Zulu 8 的真实 bin/java 执行 -cp target/classes lab.ToolchainProbe，预期 Java 8u442 和 probe=PASS。这不是自动化测试。再用空映射跑 validate：
```zsh
JAVA_HOME="$J25" /opt/homebrew/bin/mvn -t empty-toolchains.xml -gt empty-toolchains.xml validate
```
预期找不到 21 工具链而失败，不因 Maven 跑在 25 就自动降级为用 25 编译。区分插件解析失败、路径不存在与无匹配工具链。如果结果不符，先贴第一段错误。结束后可保留隔离副本，不必去全局目录清理。另开独立终端家目录核对 jenv 和 Java 仍为 Zulu 8。本机复核见 [C 的实测结果](assessment.md#c-local-result)。已缓存插件时可使用离线模式。以下命令从 B 的副本 POM 同级执行。

```zsh
J8=$(/usr/libexec/java_home -v 1.8)
"$J8/bin/java" -cp target/classes lab.ToolchainProbe
JAVA_HOME="$J25" /opt/homebrew/bin/mvn -o -t empty-toolchains.xml -gt empty-toolchains.xml validate
```
