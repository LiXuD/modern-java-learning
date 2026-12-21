# 编译给 Java 8，编译器究竟看见了什么？

2.4 的 Maven 进程跑在 JDK 25 上，Toolchains 选了 JDK 21 的 `javac`。我们分别用 21 和 25 做一轮对照，每轮固定编译器，只改目标选项。假设老服务接收一条消息，写入一个字节，再从头读取。

```java
ByteBuffer buffer = ByteBuffer.allocate(1);
buffer.put((byte) 42);
buffer.flip();
System.out.println("value=" + buffer.get());
```

`flip()` 把 limit 设为原来的 position，再把 position 归零，所以下一次读取能取到 42。这里连返回值都没有接收。把这段代码交给 JDK 8 自带的编译器，在 8 上可以运行。换成现代编译器，以下两行的结果可能不同。

```sh
javac -source 8 -target 8 -d target8 examples/src/main/java/lab/FlipProbe.java
javac --release 8 -d release8 examples/src/main/java/lab/FlipProbe.java
```

上面只对比参数，完整路径与隔离命令见[实验](experiments.md)。先想一想，哪一步决定编译器看见哪些方法？

## 一、拆开三个约束

| 问题 | 仅用 `-source 8 -target 8` | `--release 8` |
| --- | --- | --- |
| 可以写什么语法 | `-source` 选择 Java 8 语法规则 | Java 8 语法规则 |
| 要生成什么格式 | `-target` 选择 Java 8 对应的 Class 格式 | 同样生成 52.0 |
| 编译时能看到哪些平台成员 | 没有指定旧平台类库时，可能看到宿主 JDK 的新成员 | 按 Java 8 对应的受支持平台 API 编译 |

传统做法是直接用 JDK 8 编译面向 8 的代码，优点是能直接对照真实类库，代价是构建机要维护旧工具链。过去做跨版本编译还需处理匹配的引导类路径与扩展目录。现代 JDK 在支持该目标时用一个参数表达三项约束，减少手工拼接类库的配置。可支持的旧版本有限，查实际 `javac --help`。JDK 8 的 `javac` 没有这个参数。直接调用 `javac` 时不能把 `--release` 和 `-source` 或 `-target` 叠加。

OpenJDK 在为旧版本编译时会从 `lib/ct.sym` 读取历史平台的签名信息。它让编译器知道当时可用的类型和方法，无需启动旧 JVM。文件布局属于 JDK 实现细节。Class 格式、方法描述符和解析规则则由 JVMS 规定。

以本课的 Temurin 25 为例，`ct.sym` 是 ZIP 格式的归档，其中的 `.sig` 是精简的类文件。用 `--release 8` 时，编译器可以直接查到 Java 8 的类继承关系、方法参数与返回类型，无需逐版回放变更。归档中的 `java.base` 是现代 JDK 组织签名的路径，Java 8 本身尚未引入模块系统。签名能帮助编译器检查调用，运行程序仍需实际的 JVM 和类库实现。参见[查看历史签名](experiments.md#ct-sym)。

## 二、为什么两份 Class 都叫 52.0？

Java 8 的 `ByteBuffer` 从 `Buffer` 继承 `public final Buffer flip()`。Java 9 起，`ByteBuffer` 覆盖这个方法，返回更具体的 `ByteBuffer`，称为**协变返回类型**。源代码仍可写成同一句。用 `javap -c` 看实际调用，省略常量池编号后得到两种形式。

```text
仅 source/target 8   invokevirtual java/nio/ByteBuffer.flip:()Ljava/nio/ByteBuffer;
release 8           invokevirtual java/nio/ByteBuffer.flip:()Ljava/nio/Buffer;
```

`()` 表示无参数，后面的 `L…;` 表示返回的引用类型。即使源码忽略结果，本例的 javac 仍生成 `invokevirtual` 和随后的 `pop`。JVM 必须先成功解析方法引用并完成调用，才会执行这条 `pop`，丢弃返回的引用。解析失败时，这条 `pop` 没有执行机会。

Java 8 能读懂两份 Class 的文件格式。但在解析第一份调用时，它找不到返回 `ByteBuffer` 的那个版本，抛出 `NoSuchMethodError`。第二份引用的描述符能在父类中匹配，运行输出 `value=42`。这解释了为什么只看 `major version`，或者只在 JDK 25 上做一次冒烟测试，都容易漏掉故障。

<a id="source-signature"></a>
### 为什么源码不能只改返回类型，Class 却能出现两个 flip？

Java 语言规定，返回类型不参与方法签名。以下同一个类中的两次声明签名都是 `read()`。即使没有任何调用者，javac 也会拒绝这个类。考虑单独一行 `read();`，调用者甚至没有给出期望的返回类型。

```java
// 刻意构造的编译失败案例
class Duplicate {
    int read() { return 1; }
    String read() { return "1"; }
}
```

在 Class 文件中，方法名和描述符一起区分方法。描述符记录参数类型和返回类型，供方法解析和类型检查使用。用 JDK 25 在 macOS 上查看真实声明和方法体。

```zsh
J25=$(/usr/libexec/java_home -v 25)
"$J25/bin/javap" -v java.nio.ByteBuffer | grep -A3 'public java.nio.* flip();'
"$J25/bin/javap" -c java.nio.ByteBuffer | grep -A6 'public java.nio.Buffer flip();'
```

本机看到返回 ByteBuffer 的实现，以及返回 Buffer、带有 `ACC_BRIDGE` 和 `ACC_SYNTHETIC` 的桥接方法。后者调用前者，使按原有 Buffer 返回类型编译的调用仍可分派到覆盖实现。Java 8 的类库没有返回 ByteBuffer 的版本，因而无法反向满足新描述符。见[规范依据](references.md#method-signatures)。

## 三、和 2.3 的 `String.strip()` 对照

`strip()` 从 Java 11 才有。用 `--release 8` 编译这段调用，编译器找不到该方法，会拒绝生成对应的 Class。`flip()` 在 8 里已经可用，编译器能选择旧平台上的有效声明，源代码无需改动。两个例子分别展示了提前拒绝错误和正确绑定旧方法这两种效果。

| 观察到的现象 | 优先查什么 |
| --- | --- |
| 编译阶段找不到符号 | 目标版本的 API 是否存在，是否缺依赖 |
| 运行阶段 `NoSuchMethodError` | 反汇编调用方，对照运行时实际加载的类、方法名和描述符 |
| `UnsupportedClassVersionError` | 出错的那个类的版本和实际 JVM，含依赖类，详见 2.6 |

## 四、带回 Maven 项目

回看 [2.4 的独立 POM](../lesson02-04/examples/toolchain-lab/pom.xml)。Toolchains 选 **谁来编译**，Compiler Plugin 的 `release` 选 **按哪个平台编译**。对于使用现代 javac 的普通 Maven 3 项目，可在固定并支持该参数的 Compiler Plugin 版本下使用以下属性。

```xml
<properties>
  <maven.compiler.release>8</maven.compiler.release>
</properties>
```

2.4 示例还显式写了 source 和 target，便于控制本地外来属性。POM 中的插件参数和传给 javac 的参数要分开看。上一节实测的编译日志为 `forked debug release 8`，不要把三个选项原样拼到终端。Compiler Plugin 3.13.0 起，在 JDK 8 使用默认 javac 的场景可把 release 属性转换为 source 和 target，这并不会给 JDK 8 增加新选项。

**交付判断**　旧服务只能运行在 8 时，固定编译工具链和 release，检查依赖的最低版本，并在真实 Java 8 上执行覆盖关键路径的测试。若供应商 JAR 只能跑在 17，调整应用的 release 无法重编那个 JAR。可换用兼容依赖，或将升级运行时作为独立决策。反射字符串、外部服务、运行时行为变化也超出编译器能证明的范围。

[亲手对照](experiments.md) · [逐项官方依据](references.md)
