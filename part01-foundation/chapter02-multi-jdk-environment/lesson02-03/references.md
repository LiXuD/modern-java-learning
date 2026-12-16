# 官方资料及核验范围（2026-12-16）

- [IDEA SDKs](https://www.jetbrains.com/help/idea/sdk.html)：注册本地SDK，项目与模块SDK、版本管理器文件及Terminal注入。
- [Project structure settings](https://www.jetbrains.com/help/idea/project-settings-and-structure.html)：Language level、默认字节码目标、preview支持策略及输出目录。
- [Module structure settings](https://www.jetbrains.com/help/idea/configure-modules.html)：模块SDK/语言级别，较新构建JDK及交叉编译。
- [Java Compiler](https://www.jetbrains.com/help/idea/java-compiler.html)：release、逐模块target、Use compiler from module target JDK when possible选项；不得将模块文档的构建JDK规则简化为实际javac必然相同。
- [Application Run/Debug configuration](https://www.jetbrains.com/help/idea/run-debug-configuration-java-application.html)：JRE、module classpath、Build before run。
- [IDE Boot Runtime](https://www.jetbrains.com/help/idea/switching-boot-jdk.html)、[安装](https://www.jetbrains.com/help/idea/installation-guide.html)：IDE默认JBR，项目开发JDK独立。
- [Java 25 LTS and IntelliJ IDEA](https://blog.jetbrains.com/idea/2025/09/java-25-lts-and-intellij-idea/)、[2025.2 What's New](https://www.jetbrains.com/idea/whatsnew/2025-2/)、[Supported Java versions](https://www.jetbrains.com/help/idea/supported-java-versions.html)：2025.2已有Java25支持，具体build及历史preview支持待本机核验。
- [Maven support](https://www.jetbrains.com/help/idea/maven-support.html)、[Importing](https://www.jetbrains.com/help/idea/maven-importing.html)、[Runner](https://www.jetbrains.com/help/idea/maven-runner.html)、[Maven Run Configuration](https://www.jetbrains.com/help/idea/run-debug-configuration-maven.html)、[Delegate to Maven](https://www.jetbrains.com/help/idea/delegate-build-and-run-actions-to-maven.html)：Importer与Runner不同，Importer设置可能影响全IDE，POM项目模型与运行JVM区分；运行配置可覆盖。
- [Terminal](https://www.jetbrains.com/help/idea/terminal-emulator.html)、[Terminal settings](https://www.jetbrains.com/help/idea/settings-tools-terminal.html)：新版Add project JDK to PATH可能在新Terminal注入JAVA_HOME/PATH，应用级设置勿擅改，jenv覆盖需实测。
- [Maven Compiler Plugin 3.13.0 release](https://maven.apache.org/components/plugins-archives/maven-compiler-plugin-3.13.0/examples/set-compiler-release.html)、[插件要求](https://maven.apache.org/plugins-archives/maven-compiler-plugin-3.13.0/plugin-info.html)、[Maven Help evaluate](https://maven.apache.org/plugins/maven-help-plugin/evaluate-mojo.html)、[Help plugin要求](https://maven.apache.org/plugins/maven-help-plugin/plugin-info.html)：3.13.0与3.5.2要求Maven3.6.3/JDK8或以上；不声称已验证全部25插件兼容。
- [JVMS25 ClassFile](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.1)（沿用2.1核验）；Class头与运行时属性不同。

本次检索并打开JetBrains SDK/Module/Compiler/Maven/Terminal等页面；帮助页面有不同版本，实际用户IDEA Build未知；JetBrains Support专题Which JDK is IntelliJ IDEA using for your project?搜索可见但直接打开失败，未依赖其全文。无新增JEP/API条目。助手仅在Linux OpenJDK21实测Probe，IDE/Maven/macOS实际操作与菜单待用户验收。
