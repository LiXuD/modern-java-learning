# 官方依据与核验范围

2026-12-22 核对以下资料。版本规则以对应版本的 JVM 规范为准，命令输出和错误文本见[本机记录](assessment.md)。

## 文件、加载与错误

- [JVMS 25 第 4 章及 §4.1](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.1) 给出大端编码、magic、minor 与 major、69 上限、56 起的预览规则。对照 [JVMS 8 §4.1](https://docs.oracle.com/javase/specs/jvms/se8/html/jvms-4.html#jvms-4.1) 及 [JVMS 21 表 4.1-A](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.1) 核对历史映射。
- [JVMS 25 §5.3.5](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-5.html#jvms-5.3.5) 与 [§5.4](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-5.html#jvms-5.4) 区分从二进制表示创建类、链接与解析。
- [UnsupportedClassVersionError](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/UnsupportedClassVersionError.html) 自 1.2，表示不支持文件版本。[NoSuchMethodError](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/NoSuchMethodError.html) 自 1.0，结合上节的描述符案例区分。

## 实验

- [System.getProperties](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/System.html#getProperties()) 中的 java.class.version、[Class.getResourceAsStream](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/Class.html#getResourceAsStream(java.lang.String)) 和 [DataInputStream](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/io/DataInputStream.html#readUnsignedShort()) 用于比较运行时与资源。普通探针只用 Java 8 已有的正式 API。
- [JEP 247](https://openjdk.org/jeps/247) 在 JDK 9 交付。核对 [javac](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javac.html) 的目标设置与 [javap](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javap.html) 的详细输出选项。
- [JEP 238](https://openjdk.org/jeps/238) 在 JDK 9 交付。结合 [JAR 规范](https://docs.oracle.com/en/java/javase/25/docs/specs/jar/jar.html#multi-release-jar-files) 与 [jar 命令](https://docs.oracle.com/en/java/javase/25/docs/specs/man/jar.html) 核对清单、版本目录和默认选择规则。仅验证标准应用类路径。
- [JEP 12](https://openjdk.org/jeps/12) 说明预览机制和 minor 标记。[JEP 430](https://openjdk.org/jeps/430) 与 [JDK 21 发布说明](https://www.oracle.com/java/technologies/javase/21-relnote-issues.html) 确认历史样例的预览身份。选做只用 JDK 21 编译此源码，25 用于加载失败对照。
