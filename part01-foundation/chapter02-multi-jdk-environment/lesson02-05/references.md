# 2.5 官方资料与核验范围

核验日期为 2026-12-18。以下只覆盖本节参数、调用解析和示例使用的 API。

- [OpenJDK 25 的 JDKPlatformProvider](https://github.com/openjdk/jdk/blob/jdk-25-ga/src/jdk.compiler/share/classes/com/sun/tools/javac/platform/JDKPlatformProvider.java) · 对照 JEP 247 与本机日志，核对编译器如何定位 `lib/ct.sym` 和选择旧平台签名。

- JLS 25 [§5.1.5 引用拓宽转换](https://docs.oracle.com/javase/specs/jls/se25/html/jls-5.html#jls-5.1.5)、[§15.12.1 编译期查找类型](https://docs.oracle.com/javase/specs/jls/se25/html/jls-15.html#jls-15.12.1)、[§15.12.4.4 运行时定位方法](https://docs.oracle.com/javase/specs/jls/se25/html/jls-15.html#jls-15.12.4.4) · 父类引用随堂题。

- [OpenJDK JEP 247](https://openjdk.org/jeps/247) · 已核对 Delivered、Release 9、旧平台签名及 `ct.sym`。另查 [JDK 9 Release Notes](https://www.oracle.com/java/technologies/javase/9-relnotes.html)，交付版本以 JEP 为据。
- [javac 8](https://docs.oracle.com/javase/8/docs/technotes/tools/unix/javac.html) 的 Cross-Compilation Options 与 [javac 21](https://docs.oracle.com/en/java/javase/21/docs/specs/man/javac.html)、[javac 25](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javac.html) 的 `--release` 条目 · 目标范围、平台 API 及选项互斥。
- [Java 8 Buffer.flip](https://docs.oracle.com/javase/8/docs/api/java/nio/Buffer.html#flip--)、[Java 8 ByteBuffer](https://docs.oracle.com/javase/8/docs/api/java/nio/ByteBuffer.html)、[Java 9 ByteBuffer.flip](https://docs.oracle.com/javase/9/docs/api/java/nio/ByteBuffer.html#flip--)、[Java 25 ByteBuffer.flip](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/nio/ByteBuffer.html#flip()) · 对照继承关系和返回类型。类级 Since 不能用来判断某个覆盖方法何时出现。
- [Java 11 String.strip](https://docs.oracle.com/en/java/javase/11/docs/api/java.base/java/lang/String.html#strip()) · Since 11。
- JVMS 25 [§4.1 ClassFile](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.1)、[§4.3.3 方法描述符](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.3.3)、[§5.4.3.3 方法解析](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-5.html#jvms-5.4.3.3) · 版本、返回描述符、查找失败。
- [Maven Compiler Plugin 3.13.0](https://maven.apache.org/plugins-archives/maven-compiler-plugin-3.13.0/examples/set-compiler-release.html) · release 参数与 JDK 8 兼容处理，结合 [2.4 实测](../lesson02-04/assessment.md)。

<a id="method-signatures"></a>
## 2026-12-21 · 方法签名与桥接方法

- [JLS §8.4.2](https://docs.oracle.com/javase/specs/jls/se25/html/jls-8.html#jls-8.4.2) · 方法签名及同一类内覆盖等价签名的限制。
- [JVMS §4.3.3](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.3.3) 和 [§4.6](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.6) · 描述符的返回类型、方法名和描述符的唯一性、桥接方法标志。转发行为见[本机反汇编](theory.md#source-signature)。
