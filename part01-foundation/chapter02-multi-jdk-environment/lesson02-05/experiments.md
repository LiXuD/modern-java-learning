# 实验 · 只改变编译参数

在 macOS 的 zsh 中，从仓库根目录执行 `cd part01-foundation/chapter02-multi-jdk-environment/lesson02-05` 进入本节。需要完整 JDK 8 和 25，21 用于复核。没有第三方依赖。所有输出在临时目录，保留以便查看。请勿把编译产物或本机路径提交到仓库。

<a id="first"></a>
## A · 先找出两份文件的差异

只做第一步时，先看 [FlipProbe.java](examples/src/main/java/lab/FlipProbe.java)，预测同一行 `buffer.flip();` 在两种产物里是否指向完全相同的方法。再在同一个终端执行下面这组命令，观察 `flip:()` 后面各写了什么。

```zsh
J25=$(/usr/libexec/java_home -v 25)
J8=$(/usr/libexec/java_home -v 1.8)
"$J25/bin/javac" -version
"$J8/bin/java" -version
work=$(mktemp -d)
src=examples/src/main/java/lab
mkdir "$work/target" "$work/release"
"$J25/bin/javac" -source 8 -target 8 -d "$work/target" "$src/FlipProbe.java"
"$J25/bin/javac" --release 8 -d "$work/release" "$src/FlipProbe.java"
for mode in target release; do
  echo "$mode"
  "$J25/bin/javap" -v "$work/$mode/lab/FlipProbe.class" | grep -E 'major version|minor version|invokevirtual.*flip'
done
```

**观察点**　两份均应为 52.0。仅 source/target 的调用返回 ByteBuffer，release 的返回 Buffer。保留关于旧目标、引导类路径的警告，确认确实生成了新文件。找不到目标版本时先核查编译器版本及 `--help`。

## B · 同一运行时，两个结果

沿用 A 的终端。分行运行，第一条故意触发失败，第二条使用完全相同的 Java 8。

```zsh
"$J8/bin/java" -cp "$work/target" lab.FlipProbe
"$J8/bin/java" -cp "$work/release" lab.FlipProbe
"$J25/bin/java" -cp "$work/target" lab.FlipProbe
```

预期依次为 `NoSuchMethodError`（核对方法为 flip）、`value=42`、`value=42`。如果第一条也成功，先查运行时与 classpath，再查反汇编结果。若报找不到主类，检查 `-cp` 是否指向包目录 lab 的上一级。

## C · 换成 Java 8 完全没有的方法

```zsh
mkdir "$work/strip8" "$work/strip11"
"$J25/bin/javac" --release 8 -d "$work/strip8" "$src/StripProbe.java"
"$J25/bin/javac" --release 11 -d "$work/strip11" "$src/StripProbe.java"
"$J25/bin/java" -cp "$work/strip11" lab.StripProbe
```

[StripProbe.java](examples/src/main/java/lab/StripProbe.java) 需要 Java 11 的 String.strip。第一条编译应因缺少 strip 失败，第二条编译成功，在 25 上输出 `Java`。该运行没有使用 JDK 11。

<a id="reference-types"></a>
## 选做 · 同一对象，两种声明类型

从本节目录运行 [FlipReferenceProbe](examples/src/main/java/lab/FlipReferenceProbe.java)。先用父类引用调用，再用原引用调用。第一次读取后 position 回到 1，可以再次 flip。第一组的第二次调用会故意触发异常，继续观察第二组。

```zsh
J25=$(/usr/libexec/java_home -v 25)
J8=$(/usr/libexec/java_home -v 1.8)
out=$(mktemp -d)
src=examples/src/main/java/lab/FlipReferenceProbe.java
mkdir "$out/target" "$out/release"
"$J25/bin/javac" -source 8 -target 8 -d "$out/target" "$src"
"$J25/bin/javac" --release 8 -d "$out/release" "$src"
for mode in target release; do
  echo "$mode"
  "$J25/bin/javap" -v "$out/$mode/lab/FlipReferenceProbe.class" | grep -E 'major version|invokevirtual.*flip'
  "$J8/bin/java" -cp "$out/$mode" lab.FlipReferenceProbe
  echo "exit=$?"
done
```

观察 `sameObject=true` 和两条调用的描述符。两组的 `parent.flip()` 都引用 `Buffer.flip:()Ljava/nio/Buffer;`。改用 release 8 后，`buffer.flip()` 的引用类仍为 ByteBuffer，但返回描述符改为 Buffer，Java 8 能在父类找到该声明。见[实测与讲评](assessment.md#parent-flip)。下方脚本仅覆盖 A–C。

<a id="ct-sym"></a>
## 选做 · 查看 JDK 25 自带的 Java 8 平台签名

第一步在 macOS 任意目录列出归档里的两个条目。命令只读，不改变全局 Java 版本。

```zsh
J25=$(/usr/libexec/java_home -v 25)
"$J25/bin/jar" tf "$J25/lib/ct.sym" | grep -E '^8/java.base/java/nio/(ByteBuffer|Buffer)\.sig$'
```

本机可见 `Buffer.sig` 和 `ByteBuffer.sig`。这是 Temurin 25 的内部布局，其他构建可能合并多个版本的签名目录。若没有输出，先去掉行首的版本限制，查看实际路径。

第二步从本节目录运行。观察编译器实际加载的签名，再核对最终调用。

```zsh
tmp=$(mktemp -d)
"$J25/bin/javac" --release 8 -verbose -d "$tmp" examples/src/main/java/lab/FlipProbe.java 2>&1 | grep -E '/java/nio/(ByteBuffer|Buffer)\.sig'
"$J25/bin/javap" -c "$tmp/lab/FlipProbe.class" | grep -A1 'flip:'
```

第三步把两份签名以 `.class` 后缀复制到临时目录，供 javap 直接读取。仅用于查看声明。

```zsh
for type in Buffer ByteBuffer; do
  unzip -p "$J25/lib/ct.sym" "8/java.base/java/nio/$type.sig" > "$tmp/$type.class"
  "$J25/bin/javap" -s "$tmp/$type.class" | grep -E -A1 'class java.nio| flip\('
done
```

找到 `ByteBuffer extends java.nio.Buffer` 后，再到父类的输出中找 `flip()`。将返回类型与第二步的调用描述符对照。见[实测记录](assessment.md#ct-sym-result)。

## 复核脚本

```zsh
zsh examples/verify.zsh
MODERN=$(/usr/libexec/java_home -v 21) zsh examples/verify.zsh
```

[脚本](examples/verify.zsh)还用 JDK 8 自带的 javac 编译基线，对两个预期失败检查具体错误。最后应看到 `checks=PASS`。脚本的 `-XDrawDiagnostics` 用于提取 javac 诊断键，跨实现或版本可能变化。若有多套 JDK，可用 `J8` 和 `MODERN` 显式传入对应的 JDK 根目录。实测见[验收记录](assessment.md)。
