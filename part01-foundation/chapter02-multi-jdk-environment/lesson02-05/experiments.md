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
"$J25/bin/javac" --release 8 -verbose -d "$work/release" "$src/FlipProbe.java" 2>&1 | grep -E '/java/nio/(Buffer|ByteBuffer)\.sig'
for mode in target release; do
  echo "$mode"
  "$J25/bin/javap" -v "$work/$mode/lab/FlipProbe.class" | grep -E 'major version|minor version|invokevirtual.*flip'
done
```

**观察点**　保留两条签名加载日志，可同时补核 ct.sym 选做第三步。若筛选后没有输出，去掉管道后的 grep 查看完整诊断。两份均应为 52.0。仅 source/target 的调用返回 ByteBuffer，release 的返回 Buffer。保留关于旧目标、引导类路径的警告，确认确实生成了新文件。找不到目标版本时先核查编译器版本及 `--help`。

<a id="runtime"></a>
## B · 同一运行时，两个结果

沿用 A 的终端和 work、J25。先在同一套 Java 8 下运行两份产物，再用 Java 25 运行原来的 target 产物。保留异常、输出和退出码，三次运行之间不重新编译。

```zsh
J8=$(/usr/libexec/java_home -v 1.8)
"$J8/bin/java" -version

for mode in target release; do
  echo "Java 8 / $mode"
  "$J8/bin/java" -cp "$work/$mode" lab.FlipProbe
  echo "exit=$?"
done

echo "Java 25 / target"
"$J25/bin/java" -cp "$work/target" lab.FlipProbe
echo "exit=$?"
```

预期依次为 `NoSuchMethodError`（核对方法为 flip）、`value=42`、`value=42`。如果第一条也成功，先查运行时与 classpath，再查反汇编结果。若报找不到主类，检查 `-cp` 是否指向包目录 lab 的上一级。

<a id="strip"></a>
## C · 换成 Java 8 完全没有的方法

沿用 J25 和 src。下方写法兼容 src 指向源码目录或 FlipProbe.java 文件。每次使用新目录，只运行本次编译成功的产物，分别记录编译与运行的退出码。

```zsh
stripSrc="${src%/FlipProbe.java}/StripProbe.java"
outC=$(mktemp -d)
for v in 8 11; do
  echo "release $v"
  if "$J25/bin/javac" --release "$v" -d "$outC/$v" "$stripSrc"; then
    echo "compile=0"
    "$J25/bin/java" -cp "$outC/$v" lab.StripProbe
    echo "run=$?"
  else
    echo "compile=$?"
  fi
done
```

[StripProbe.java](examples/src/main/java/lab/StripProbe.java) 需要 Java 11 的 String.strip。第一条编译应因缺少 strip 失败，第二条编译成功，在 25 上输出 `Java`。该运行没有使用 JDK 11。

<a id="dependency-check"></a>
## 选做 · 应用为 52，依赖为 61

在本节目录运行 [dependency-check.zsh](examples/dependency-check.zsh)。需要 macOS、zsh、完整的 JDK 8、21、25、Maven 3.9.x 及本地已缓存的 Toolchains 3.2.0、Compiler 3.13.0 和打包所需插件。脚本沿用 2.4 的映射模板，在新临时目录创建本地 Maven 双模块示例。只执行离线 package，无需安装或发布实验制品。

```zsh
zsh examples/dependency-check.zsh
```

查看脚本打印的临时目录中的 build.log 和 run.log。两次 Java 8 运行先仅启动，再调用依赖。看到预期的版本异常后，脚本保留应用 JAR，仅替换自有示例库并重跑。最终的 checks=PASS 表示成功复现和修复故障。此脚本只验证示例中的两个类。实际构建还应检查最终运行类路径上的直接与传递依赖，详见[迁移清单](../../../docs/05-migration-checklist.md)。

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

第一步在 macOS 任意目录查看文件大小和开头 30 个条目。命令只读，不改变全局 Java 版本。

```zsh
J25=$(/usr/libexec/java_home -v 25)
ls -lh "$J25/lib/ct.sym"
"$J25/bin/jar" tf "$J25/lib/ct.sym" | head -30
```

以 `8/java.activation/javax/activation/CommandMap.sig` 为例，首段表示适用版本，第二段是归档使用的模块分组，剩余部分对应 `javax.activation.CommandMap` 的签名。此处的分组不能说明 Java 8 已有模块系统。

<a id="ct-sym-groups"></a>
### 第二步 · 查找两个类的所有签名

沿用上一终端的 J25，从整个归档筛选，去掉 head 的行数限制。

```zsh
"$J25/bin/jar" tf "$J25/lib/ct.sym" | grep -E '/java/nio/(Buffer|ByteBuffer)\.sig$'
```

[OpenJDK 25 的平台选择代码](https://github.com/openjdk/jdk/blob/jdk-25-ga/src/jdk.compiler/share/classes/com/sun/tools/javac/platform/JDKPlatformProvider.java) 把目标版本转为大写的 36 进制表示。在这里，每个字符代表一个独立版本。目录 `9A` 表示 9 和 10，`9ABC` 表示 9、10、11、12 可共用其中的签名。不同类的分组可以不同。目录结构属于实现细节，不能据此直接断言某个方法在哪一版变化。

用 `--release 11` 做预测，分别找出目录名含 `B` 的 Buffer.sig 和 ByteBuffer.sig。之后在第三步中验证。

<a id="ct-sym-load"></a>
### 第三步 · 从本节目录运行，观察编译器实际加载的签名和最终调用

先沿用 J25，观察 Java 11 目标的两条加载日志。若没有输出，去掉管道后的筛选，查看编译器原始诊断。

```zsh
tmp=$(mktemp -d)
src=examples/src/main/java/lab/FlipProbe.java
"$J25/bin/javac" --release 11 -verbose -d "$tmp/11" "$src" 2>&1 | grep -E '/java/nio/(Buffer|ByteBuffer)\.sig'
```

<a id="ct-sym-compare"></a>
沿用同一终端的 J25、src 和 tmp，保留刚才的 Java 11 目标产物。再把同一份源码编译到独立的 Java 8 目标目录。对照两组输出中的主版本、`flip:()` 后的返回类型和紧随调用的指令。

```zsh
"$J25/bin/javac" --release 8 -verbose -d "$tmp/8" "$src" 2>&1 | grep -E '/java/nio/(Buffer|ByteBuffer)\.sig'
for v in 11 8; do
  echo "release $v"
  "$J25/bin/javap" -v "$tmp/$v/lab/FlipProbe.class" | awk '/major version/ {print} /invokevirtual.*flip:/ {print; getline; print}'
done
```

<a id="ct-sym-declarations"></a>
### 第四步 · 查看 Java 8 的声明

若上一步只保留了反汇编输出，可在同一终端将 Java 8 目标编到新的临时子目录，补看加载路径。原有两份 Class 保留。

```zsh
"$J25/bin/javac" --release 8 -verbose -d "$(mktemp -d)" "$src" 2>&1 | grep -E '/java/nio/(Buffer|ByteBuffer)\.sig'
```

把两份签名以 `.class` 后缀复制到临时目录，供 javap 直接读取。仅用于查看声明。

```zsh
for type in Buffer ByteBuffer; do
  unzip -p "$J25/lib/ct.sym" "8/java.base/java/nio/$type.sig" > "$tmp/$type.class"
  "$J25/bin/javap" -s "$tmp/$type.class" | grep -E -A1 'class java.nio| flip\('
done
```

找到 `ByteBuffer extends java.nio.Buffer` 后，再到父类的输出中找 `flip()`。将返回类型与第三步使用 release 8 时的调用描述符对照。见[实测记录](assessment.md#ct-sym-result)。

## 复核脚本

```zsh
zsh examples/verify.zsh
MODERN=$(/usr/libexec/java_home -v 21) zsh examples/verify.zsh
```

[脚本](examples/verify.zsh)还用 JDK 8 自带的 javac 编译基线，对两个预期失败检查具体错误。最后应看到 `checks=PASS`。脚本的 `-XDrawDiagnostics` 用于提取 javac 诊断键，跨实现或版本可能变化。若有多套 JDK，可用 `J8` 和 `MODERN` 显式传入对应的 JDK 根目录。实测见[验收记录](assessment.md)。
