# 实验 · 从文件头到正在运行的类

macOS、zsh。实验 A 只需 JDK 25，B、C 再用 JDK 8，选做用 JDK 21 和 25。使用 [check.zsh](examples/check.zsh) 和 [VersionProbe.java](examples/src/main/java/lab/VersionProbe.java)，无外部 Java 依赖。脚本按版本调用 `java_home -F`，也可传入 J8、J21、J25 指定安装目录。每次新建临时目录，保留产物，不改全局 JDK、jenv 或仓库配置。

<a id="first"></a>
## A · 只做一次文件头检查

先预测 `00 37` 与 `00 3D` 分别代表多少。**在仓库根目录**执行这一条命令。

```zsh
zsh part01-foundation/chapter02-multi-jdk-environment/lesson02-06/examples/check.zsh A
```

同一个 javac 25 用 8、11、17 三个目标编译同一份源码。每组先用 od 读前八个字节，再用 javap 读取两个版本字段。JDK 25 可能提示目标 8 已过时，保留警告，核对是否有三组输出与 `A checks=PASS`。

回传三组 release、十六进制行和 minor / major 行即可，省略本机路径。请解释第二组为何写作 55.0，以及这份文件作为主类交给 Java 8 时能否看到 `entered main`。**先停在这里**，核对后再做 B。

### 想拆开命令时

以下是脚本核心步骤的手工版。从仓库根目录执行，不依赖上一条命令留下的变量。

```zsh
J25=$(/usr/libexec/java_home -F -v 25)
src=part01-foundation/chapter02-multi-jdk-environment/lesson02-06/examples/src/main/java/lab/VersionProbe.java
out=$(mktemp -d)
"$J25/bin/javac" --release 11 -d "$out" "$src"
od -An -tx1 -N8 "$out/lab/VersionProbe.class"
"$J25/bin/javap" -J-Duser.language=en -v "$out/lab/VersionProbe.class" | grep -E '(minor|major) version:'
```

<a id="runtime"></a>
## B · 主类能否进入 main

从仓库根目录运行。脚本重新生成 A 的三份文件，另加 javac 8 直接编译的基线。在本轮内，两台 JVM 共用每个目标的原文件。

```zsh
zsh part01-foundation/chapter02-multi-jdk-environment/lesson02-06/examples/check.zsh B
```

先核对基线，再记录三种目标分别在 Java 8 和 25 的结果。成功时记录 `entered main`、`java.class.version` 和 `resource.version`。失败时找具体异常、类名、两个版本和退出码。先看到 JNI 提示时继续往下看。预期 Java 8 拒绝两个较新的主类，Java 25 可运行全部三个目标。为什么运行时报告 69.0，文件却仍是 52.0？

<a id="jar"></a>
## C · 把两份同名 Class 放进同一个 JAR

```zsh
zsh part01-foundation/chapter02-multi-jdk-environment/lesson02-06/examples/check.zsh C
```

从仓库根目录运行。脚本选 A 中 8 和 17 的产物打包。找到清单标记、基础路径与 17 版本路径。预测 Java 8 和 Java 25 各自读取的版本，再核对两组输出。预期分别为 52.0、61.0。如果 Java 25 也读到 52.0，检查清单、版本目录和多版本处理相关运行参数。

<a id="preview"></a>
## 选做 · 同一份预览 Class 的三次启动

```zsh
zsh part01-foundation/chapter02-multi-jdk-environment/lesson02-06/examples/check.zsh preview
```

复用[历史样例](../../../preview-lab/jdk21/lesson01-05/Template21.java)。编译使用 JDK 21 的 `--enable-preview --release 21`。依次在 21 不开预览、21 开预览、25 开预览运行。预计只有中间一次成功。记录 `FF FF` 出现在哪里，以及两次错误提示有何不同。

所有步骤均可单独执行，`all` 包含选做。脚本遇到非预期结果会中止，预期的版本错误属于实验的一部分。助手的[本机结果](assessment.md)与学员验收分开记录。
