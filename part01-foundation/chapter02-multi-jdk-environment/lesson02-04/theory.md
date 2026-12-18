# Maven、编译器、目标与验证运行时

| 层次 | 实验设置 | 证据 |
| --- | --- | --- |
| 谁启动 Maven | 单次 JAVA_HOME 指向 25 | 同一次构建使用 -V 打印 Maven Java version |
| 谁执行编译 | POM 要求 [21,22)，临时映射指向 21 | 编译插件的 Toolchain 行；必要时检查实际可执行路径及版本 |
| 面向哪个 Java 编译 | Compiler Plugin 的 release=8 | 编译参数与 javap 的 major/minor 52/0 |
| 谁运行产物 | 用绝对路径单独启动 Zulu 8 | 探针的 java.version 和成功输出 |

过去可让 Maven 和 javac 都跑在同一个 JDK 8 上，简单且贴近旧生产；也可用高版本 Maven JVM 加 release=8 交叉编译，但这并没有改变编译器的 JDK。Toolchains 适用于 Maven 或其插件需要更高运行环境、又需要明确控制编译器 JDK 的场景。它不启动或替换 Maven JVM、不下载 JDK、不自动约束所有插件，也不是 IDE 的 Project SDK。

POM 表达团队的版本要求；构建机的 toolchains.xml 将元数据映射到实际 jdkHome。标准 toolchain 目标在 validate 解析并存入构建上下文。支持 toolchain 的插件可读取它；例如本节固定的 Compiler Plugin 3.13.0 选中后使用该 JDK 的 javac。插件级覆盖可能改变选择，不应只凭配置断言。路径标签不是版本探测，用对应 bin/javac -version 核实。release=8 限制编译语言、字节码及目标平台 API，不保证第三方库或全部运行行为兼容。JDK 8 的 javac 本身不接受 --release；此实验选择 21 的编译器而不是 8，避免混淆。此外，Surefire 可采用或覆盖工具链；仅运行 clean compile 没有执行测试，独立探针也不是完整测试。后续再学测试 JVM 与 CI 配置。

传统手写映射是本节必做，便于可控地验证不匹配。Toolchains Plugin 3.2.0 起也有发现与选择已安装 JDK 的机制，选做了解，不与本实验的显式映射混用。
