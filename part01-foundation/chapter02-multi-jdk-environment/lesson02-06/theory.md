# JVM 从哪里读出 55.0？

<a id="header"></a>
## 一、先读八个字节

上节的主类用 `javac --release 11` 编译。Java 8 启动时报告版本过高。有一个容易漏掉的细节，即使把方法体清空，主类仍然是 55.0，Java 8 仍然无法进入它的 `main`。只需读文件开头，就能解释这次失败。

```text
偏移量     0  1  2  3    4  5    6  7
文件内容   CA FE BA BE   00 00   00 37
字段       magic         minor   major
十进制                   0       55
```

[JVM 规范 §4.1](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.1) 把 magic 定义为四字节标记。接下来两个字段各占两字节，都是无符号整数，高字节在前。最后两个字节为 `00 37`，换算成十进制是 0 × 256 + 3 × 16 + 7 = 55。**文件先放 minor，书写版本时先写 major**，所以写成 `55.0`。点号分隔两个整数，不能按小数理解。

如果只想先练一次，遮住下面的表，把最后两个字节换成 `00 3D`，自己换算一次。再做[实验 A](experiments.md#first)。

| Java 目标 | 普通 javac 产物 | 文件最后一个版本字段（十六进制） |
| --- | --- | --- |
| 8 | 52.0 | 00 34 |
| 11 | 55.0 | 00 37 |
| 17 | 61.0 | 00 3D |
| 21 | 65.0 | 00 41 |
| 25 | 69.0 | 00 45 |

表中可用「Java 功能版本号加 44」速算 major。这里说的字节码版本指整个 Class 文件的格式版本。只看这八个字节可以判断版本，无法证明其余结构和指令都合法，也读不出编译器的厂商或补丁号。

## 二、同一份 52.0 为什么会打印 69.0？

在 JDK 8 上直接用 javac 编译，可以获得 52.0。用 JDK 25 的 javac 加 `--release 8` 也能获得 52.0。前者需要维护旧工具链，后者方便统一构建环境。两种方式都要在目标运行时验证。这次固定源码，分别编译到独立目录，运行时不再编译。

[VersionProbe](examples/src/main/java/lab/VersionProbe.java) 一进入 main 就打印标记，再从两个地方取数。

```java
System.out.println("java.class.version=" + System.getProperty("java.class.version"));
// in 是打开自身 Class 资源、读过 magic 的 DataInputStream
int minor = in.readUnsignedShort();
int major = in.readUnsignedShort();
System.out.println("resource.version=" + major + "." + minor);
```

第一行向**当前进程**询问它识别的最新 Class 格式。后两次读取针对**资源文件**。Java 25 运行 Java 8 目标时分别得到 69.0 和 52.0，原文件仍是 52.0。使用无符号读取还能把 `FF FF` 正确读成 65535。这里用单一类路径和默认加载器，资源与示例类相对应。自定义类加载器、重复类或探针改写可能使资源与实际定义的字节不同。

## 三、看错误里的类名，再判断失败时机

| 现场 | 触发点 | 下一步 |
| --- | --- | --- |
| Java 8 加载 55.0 的主类 | 定义主类时发生 `UnsupportedClassVersionError`，进不了 main | 查启动 JVM 和这份主类的文件头 |
| 主类 52.0，导出时才加载普通依赖 61.0 | 主类能启动，加载依赖时同样发生版本错误 | 按错误里的类名找到实际依赖，复现导出路径 |
| 52.0 的类调用 Java 8 中不存在的 flip 描述符 | 解析方法引用时发生 `NoSuchMethodError` | 用 javap 检查调用方描述符及运行时类库，回看 [2.5](../lesson02-05/theory.md) |

JVM 可提前或延迟解析符号引用。表中第二行描述[上节实测路径](../lesson02-05/experiments.md#dependency-check)，不能断言所有依赖都等到首次调用才加载。异常栈中的线程名 `"main"` 也不能证明主类的 main 已执行。实验 B 用第一条打印语句标记这条边界。

如果只有构建插件报告无法解析某个 major，先查报错工具和它内置的解析库。构建工具读文件失败与部署 JVM 定义类失败需要分别定位。

## 四、一个 JAR 里有 61.0，就必须拒绝部署到 8 吗？

普通 JAR 的导出类只有 61.0，Java 8 一旦需要它就会失败。现在看[实验 C](experiments.md#jar)的另一种布局。

```text
META-INF/MANIFEST.MF                          Multi-Release: true
lab/VersionProbe.class                        52.0
META-INF/versions/17/lab/VersionProbe.class   61.0
```

Java 8 在普通应用类路径上读取根目录版本。Java 9 起支持多版本 JAR。默认加载器在启用多版本处理时，从不超过运行时功能版本的最高适用目录逐级向下查找，最低到 9，再回到根目录。Java 25 在这里选中 17 目录，Java 11 会用根目录。选择依据是归档布局和运行时版本，不能指望某个被选中的 Class 太新时自动退回。

`javac --release 17` 产生目标文件，`jar --release 17` 决定后续文件在包中的位置。多版本 JAR 可以兼顾旧平台和新版实现，代价是需要维护各版本的接口一致性，并分平台验证。全包取最大 major 会误判这份 JAR，只查根目录又会漏掉新版实现。

## 五、为什么 65.65535 在 25 上也会失败？

按 JVMS 25，major 从 56 起，minor 只允许 0 或 65535。后者表示依赖对应版本的预览特性。JDK 21 的预览类 65.65535 需要 **Java 21 且开启预览**。Java 25 即使加 `--enable-preview` 也不能加载它。普通 65.0 没有这项要求。不要对 45–55 的历史格式套用预览规则。详见[隔离对照](experiments.md#preview)。

## 六、修复后如何验收

以最低运行时 Java 8 为例，先固定候选包、运行命令和依赖。核对该环境实际使用的普通类，major 高于 52 就超出上限，52 对应的上限是 52.0。排查直接与传递依赖、多版本目录和重复类。自有源码可按目标重新编译，有问题的外部依赖须换成兼容版本，或另行评估升级运行时。手改头部数字不会转换指令、常量池或 API。

修复后重新打包，重新检查最终制品，在真实 Java 8 上针对同一份新包运行启动与关键业务路径。只要必需类无法加载或关键路径失败，就停止发布。版本检查只覆盖格式这一项。

[动手验证](experiments.md) · [官方出处与核验范围](references.md)
