# 核验来源（2026-12-18）
- [Maven Toolchains 指南](https://maven.apache.org/guides/mini/guide-using-toolchains.html)：两份配置、版本匹配、插件支持和发现机制。
- [标准 toolchain goal](https://maven.apache.org/plugins/maven-toolchains-plugin/toolchain-mojo.html)：validate 与构建上下文；示例固定 3.2.0，不声称是最新版。
- [Compiler Plugin 3.13.0 实现](https://maven.apache.org/plugins-archives/maven-compiler-plugin-3.13.0/xref/org/apache/maven/plugin/compiler/AbstractCompilerMojo.html)：选中工具链后定位实际编译器。
- [Maven 3.9 CLI](https://maven.apache.org/ref/3.9.11/maven-embedder/cli.html)：-V、-t、-gt。
- [Surefire 参数](https://maven.apache.org/components/surefire/maven-surefire-plugin/test-mojo.html)：测试 JVM 可单独指定。不等同本节 compile。
