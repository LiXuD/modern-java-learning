# 官方资料及核验范围（2026-12-16）

- [IDEA SDKs](https://www.jetbrains.com/help/idea/sdk.html)：注册本地SDK，项目与模块SDK、SDK 继承与选择。
- [Project structure settings](https://www.jetbrains.com/help/idea/project-settings-and-structure.html)：Language level、默认字节码目标、preview支持策略及输出目录。
- [Module structure settings](https://www.jetbrains.com/help/idea/configure-modules.html)：模块SDK/语言级别，较新构建JDK及交叉编译。
- [Java Compiler](https://www.jetbrains.com/help/idea/java-compiler.html)：release、逐模块target、Use compiler from module target JDK when possible选项；不得将模块文档的构建JDK规则简化为实际javac必然相同。
- [Application Run/Debug configuration](https://www.jetbrains.com/help/idea/run-debug-configuration-java-application.html)：JRE、module classpath、Build before run。
- [IDE Boot Runtime](https://www.jetbrains.com/help/idea/switching-boot-jdk.html)、[安装](https://www.jetbrains.com/help/idea/installation-guide.html)：IDE默认JBR，项目开发JDK独立。
- [Java 25 LTS and IntelliJ IDEA](https://blog.jetbrains.com/idea/2025/09/java-25-lts-and-intellij-idea/)、[2025.2 What's New](https://www.jetbrains.com/idea/whatsnew/2025-2/)、[Supported Java versions](https://www.jetbrains.com/help/idea/supported-java-versions.html)：2025.2已有Java25支持，具体build及历史preview支持待本机核验。
- [Maven support](https://www.jetbrains.com/help/idea/maven-support.html)、[Importing](https://www.jetbrains.com/help/idea/maven-importing.html)、[Runner](https://www.jetbrains.com/help/idea/maven-runner.html)、[Maven Run Configuration](https://www.jetbrains.com/help/idea/run-debug-configuration-maven.html)、[Delegate to Maven](https://www.jetbrains.com/help/idea/delegate-build-and-run-actions-to-maven.html)：Importer与Runner不同，Importer设置可能影响全IDE，POM项目模型与运行JVM区分；运行配置可覆盖。
- [Terminal](https://www.jetbrains.com/help/idea/terminal-emulator.html)、[Terminal settings](https://www.jetbrains.com/help/idea/settings-tools-terminal.html)：终端配置按版本查证，见下方复核。
- [Maven Compiler Plugin 3.13.0 release](https://maven.apache.org/components/plugins-archives/maven-compiler-plugin-3.13.0/examples/set-compiler-release.html)、[插件要求](https://maven.apache.org/plugins-archives/maven-compiler-plugin-3.13.0/plugin-info.html)、[Maven Help evaluate](https://maven.apache.org/plugins/maven-help-plugin/evaluate-mojo.html)、[Help plugin要求](https://maven.apache.org/plugins/maven-help-plugin/plugin-info.html)：3.13.0与3.5.2要求Maven3.6.3/JDK8或以上；不声称已验证全部25插件兼容。
- [JVMS25 ClassFile](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.1)（沿用2.1核验）；Class头与运行时属性不同。

开课归档时检索并打开JetBrains SDK/Module/Compiler/Maven/Terminal等页面；帮助页面有不同版本，实际用户IDEA Build未知；JetBrains Support专题Which JDK is IntelliJ IDEA using for your project?搜索可见但直接打开失败，未依赖其全文。无新增JEP/API条目。开课归档时助手仅在Linux OpenJDK21实测Probe，IDE/Maven/macOS实际操作与菜单待用户验收。

## 按本机 2026.1 版本复核（2026-12-16）

- [创建 Java 项目](https://www.jetbrains.com/help/idea/2026.1/creating-and-running-your-first-java-application.html)核对新建向导、IntelliJ 构建系统与 JDK 选择。
- [SDKs](https://www.jetbrains.com/help/idea/2026.1/sdk.html) 区分已安装、IDE 登记和项目选用，说明从磁盘添加及 IDE 自身运行时。[Java 支持范围](https://www.jetbrains.com/help/idea/2026.1/supported-java-versions.html)列有 Java 25 正式特性。
- [新建模块](https://www.jetbrains.com/help/idea/2026.1/creating-and-managing-modules.html)与[项目](https://www.jetbrains.com/help/idea/2026.1/project-settings-and-structure.html)、[模块](https://www.jetbrains.com/help/idea/2026.1/configure-modules.html)、[Java Compiler](https://www.jetbrains.com/help/idea/2026.1/java-compiler.html) 和 [Application](https://www.jetbrains.com/help/idea/2026.1/run-debug-configuration-java-application.html) 分别核对继承、语言级别、编译器及运行 JRE。
- [Maven](https://www.jetbrains.com/help/idea/2026.1/maven-support.html) 说明 Runner 的 JDK 设置影响当前项目，Importer 的 JDK 设置影响整个应用。[Terminal](https://www.jetbrains.com/help/idea/2026.1/terminal-emulator.html) 和[终端设置](https://www.jetbrains.com/help/idea/2026.1/settings-tools-terminal.html)未检索到上述项目 JDK 开关。以界面和实测为准，不由文档缺项推定功能不存在。
- [Apache Maven 编译目标指南](https://maven.apache.org/plugins/maven-compiler-plugin/examples/set-compiler-release.html) 的 Building on JDK 8 段说明 Compiler Plugin 3.13.0 起默认 javac 在 JDK 8 使用 source/target。已在[本机示例](assessment.md#mac-baseline)复核，未验证 IDEA Runner。无新增 JEP 或 API。

## 2026-12-17 API 兼容性对照

- [JEP 269](https://openjdk.org/jeps/269) 与 [List.of(E, E)](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/util/List.html#of(E,E)) 核对集合工厂方法与 Since 9。
- [JEP 247](https://openjdk.org/jeps/247) 和 [javac 25](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javac.html) 说明面向旧平台的编译参数与 API 范围。
- [JVMS 25 §5.4.3.4](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-5.html#jvms-5.4.3.4) 核对接口方法解析失败的 NoSuchMethodError。

- [Java 11 String.strip()](https://docs.oracle.com/en/java/javase/11/docs/api/java.base/java/lang/String.html#strip()) 核对 Since 11。[JVMS §5.4.3.3](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-5.html#jvms-5.4.3.3) 核对类方法解析失败。[javac 25](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javac.html) 明确 --release 与 -source、-target 互斥。
- [IDEA 2026.1 移动重构](https://www.jetbrains.com/help/idea/2026.1/move-refactorings.html) 用于在同一模块内调整包路径。

## 源码根与包声明（2026-12-17）

[Java 语言规范 §7.4.1](https://docs.oracle.com/javase/specs/jls/se25/html/jls-7.html#jls-7.4.1)说明包声明的作用。[Maven 标准布局](https://maven.apache.org/guides/introduction/introduction-to-the-standard-directory-layout.html)和 [Gradle Java 插件](https://docs.gradle.org/current/userguide/java_plugin.html)核对默认源码目录。[IDEA 2026.1 目录标记](https://www.jetbrains.com/help/idea/2026.1/content-roots.html)说明源码根与包前缀设置。

## C2-2 首个 Application（2026-12-17）

- [IDEA 2026.1 运行与调试配置](https://www.jetbrains.com/help/idea/2026.1/run-debug-configuration.html)核对临时配置和固定配置的创建方式。
- [Application 字段](https://www.jetbrains.com/help/idea/2026.1/run-debug-configuration-java-application.html)核对 JRE、主类、工作目录、修改选项、模块类路径与启动前构建。中文标签对照本机 2026.1 简体中文资源，未实操用户界面。
