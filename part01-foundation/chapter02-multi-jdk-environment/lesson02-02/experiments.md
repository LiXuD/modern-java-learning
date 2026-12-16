# 分步实践（macOS zsh + jenv0.5.5）

## A. 当前基线（用户已实测通过，2026-12-16）
```sh
echo "=== shell / jenv ==="
echo "SHELL=$SHELL"
jenv --version
jenv global
jenv version
echo "JENV_VERSION=${JENV_VERSION:-未设置}"
echo "JAVA_HOME=${JAVA_HOME:-未设置}"
echo "JDK_HOME=${JDK_HOME:-未设置}"
echo "=== 命令路径 ==="
type -a java javac mvn
jenv which java
jenv which javac
jenv javahome
java -version
javac -version
mvn -version
echo "=== plugin / Maven wrapper ==="
ls -1 "${JENV_ROOT:-$HOME/.jenv}/plugins"
grep -nE 'JAVA_HOME|exec ' /opt/homebrew/bin/mvn
```
如grep无匹配或路径不存在，保留错误；不读取/发送整个env、PATH、配置文件或凭据。用户回传输出后再进行启用插件。此前状态是全局8、JAVA_HOME未设置、Maven曾使用Homebrew25，实际以本次为准。

## B. Maven显式JAVA_HOME对照（用户实测通过，未改父Shell）
```sh
JAVA_HOME="$(jenv prefix zulu64-1.8.0.442)" /opt/homebrew/bin/mvn -version
JAVA_HOME="$(jenv prefix temurin64-25.0.5.1)" /opt/homebrew/bin/mvn -version
echo "JAVA_HOME=${JAVA_HOME:-未设置}"
jenv version
```
先确认prefix返回对应完整JDK且存在bin/java、bin/javac。预期若已安装包装器支持覆盖，Maven分别运行于Zulu8、Temurin25，外层配置不变；若不同保留错误，检查包装器/mavenrc，不强行修改。只运行-version，不构建项目。

## C. export插件（用户实测通过，2026-12-16）
在新测试终端（先确认无正在运行的旧项目）启用：
```sh
jenv enable-plugin export
```
插件注册跨会话持久；关闭测试终端，再新开正常交互终端。不要在同一行执行检查；不再追加init或固定JAVA_HOME。分别执行：
```sh
jenv doctor
jenv version
echo "JAVA_HOME=${JAVA_HOME:-未设置}"
echo "JDK_HOME=${JDK_HOME:-未设置}"
jenv javahome
"$JAVA_HOME/bin/java" -version
java -version
javac -version
mvn -version
```
预期当前全局8且在无local/shell覆盖的目录中JAVA_HOME指向8完整JDK（可能是注册链接），Maven是否一致以实测为准。若空则检查插件/init/precmd，避免重复配置。恢复：仅当本次新增插件且用户希望恢复时执行jenv disable-plugin export，关闭测试终端并新开验证；旧会话可能仍有钩子或变量。

## D. local/shell优先级与恢复（用户实测通过，2026-12-16）
从不含项目版本配置的目录开启新终端，确认jenv version为全局8且无JENV_VERSION。创建临时目录，记录原目录：
```sh
START_DIR="$PWD"
LAB22=$(mktemp -d)
cd "$LAB22"
```
以下每条切换命令独立提交，待提示符出现再执行检查（不要整块粘贴为复合脚本）：
```sh
jenv local temurin64-25.0.5.1
```
下一提示符：
```sh
cat .java-version
jenv version
echo "$JAVA_HOME"
java -version
javac -version
mvn -version
```
创建子目录并进入（单条提交）：
```sh
mkdir child && cd child
```
下一提示符jenv version、java -version应继承25；再独立执行：
```sh
jenv shell temurin64-21.0.13.1
```
下一提示符检查jenv version、echo "$JAVA_HOME"、java/javac -version、mvn -version，预期21；单命令覆盖：
```sh
JENV_VERSION=zulu64-1.8.0.442 java -version
java -version
```
分别为8和21；单命令覆盖不保证外层JAVA_HOME同步。再独立执行jenv shell --unset，下一提示符核对25及JAVA_HOME。cd "$LAB22" 后确认处于自己创建的目录，执行jenv local --unset（仅删除该实验目录配置），下一提示符核对回到全局8（若祖先有版本配置则以jenv version解释）；cd "$START_DIR" 后检查恢复原目录适用配置。不删除真实项目文件、不改global。

## E. 同一复合命令的边界（用户选做实测通过，2026-12-16）
在已启用export的交互测试终端，确认当前版本8和JAVA_HOME；在临时目录重新创建local25并从无local目录进入。可通过同一复合命令切换目录后立即打印jenv version与JAVA_HOME，对照下一提示符的值。预期0.5.5 precmd可能尚未刷新；实际受当前Shell其他钩子影响。脚本可靠方式为在子Shell显式设置：
```sh
(
  export JAVA_HOME="$(jenv prefix temurin64-25.0.5.1)"
  export PATH="$JAVA_HOME/bin:$PATH"
  "$JAVA_HOME/bin/java" -version
  /opt/homebrew/bin/mvn -version
)
```
先检查prefix成功；父Shell不变。也可用显式JAVA_HOME单次执行Maven。不要在脚本内仅设JENV_VERSION就断言所有工具同步。

## F. Java环境属性小实验（选做）
仓库根目录下SRC=part01-foundation/chapter02-multi-jdk-environment/lesson02-02/examples/EnvironmentProbe.java；如本地未同步且工作区有修改，先git status --short，保留用户修改，安全同步后执行。以8绝对路径编译到mktemp目录，用25绝对路径运行一次，分别设置JAVA_HOME为8与25，观察System.getenv和System.getProperty。示例：
```sh
SRC=part01-foundation/chapter02-multi-jdk-environment/lesson02-02/examples/EnvironmentProbe.java
JDK8=$(jenv prefix zulu64-1.8.0.442)
JDK25=$(jenv prefix temurin64-25.0.5.1)
OUT22=$(mktemp -d)
"$JDK8/bin/javac" -d "$OUT22" "$SRC" &&
JAVA_HOME="$JDK8" "$JDK25/bin/java" -cp "$OUT22" EnvironmentProbe
JAVA_HOME="$JDK25" "$JDK25/bin/java" -cp "$OUT22" EnvironmentProbe
```
预期java.version均25，java.home均25运行时；JAVA_HOME随命令传入而变。不把预期当实测。

## G. 真实学习项目配置（经用户确认）
先git status --short，检查根目录是否已有.java-version/.jenv-version、是否已跟踪。只有用户决定采用目录级配置后才执行jenv local temurin64-25.0.5.1；不覆盖既有配置，不自动提交个人别名，不改仓库根目录文件。进入/离开项目分别验证。IDE/Maven toolchain及团队约定后续课程解决。
本节新命令与Java示例未实际运行；2.1历史实测已归档，本节用户待执行。先提交A/B，再逐项验收，不要求一次全部完成。

2026-12-16：A/B实测通过，Maven分别运行Zulu8、Temurin25，默认环境仍Homebrew25且父Shell JAVA_HOME未设置；C/D及后续验收待执行。见[验收记录](assessment.md)。

2026-12-16：C实测通过，export已启用、doctor正常、JAVA_HOME/JDK_HOME与Zulu8一致，Maven JVM也为Zulu8。下一步D临时目录local/shell/单命令选择及恢复，分条切换并在下一提示符检查，保留全局8及正常工作的插件，不改真实项目。

2026-12-16：D实测通过，local25→子目录25→shell21→单命令8→21→shell --unset恢复25→local --unset恢复8。已检查阶段JAVA_HOME/Maven同步，单命令只验证java。E/F仍选做，理论题待答；见[验收](assessment.md)。

2026-12-16：用户实际采用同一行 `jenv shell temurin64-25.0.5.1; jenv version; echo "JAVA_HOME=$JAVA_HOME"; java -version; mvn -version`，java25而JAVA_HOME/Maven仍8；下一提示符检查全部25，shell --unset后恢复全局8。与预期一致，E验收通过。F仍选做，理论题待答；见[验收](assessment.md)。
