# 分步骤实践

## A. 本机盘点（当前第一步，先不要安装）
```sh
sw_vers
uname -m
echo "$SHELL"
brew --version
brew --prefix
/usr/libexec/java_home -V
ls -1 /Library/Java/JavaVirtualMachines
brew list --cask
brew list --formula | grep -E '^(openjdk(@[0-9]+)?|maven)$'
echo "JAVA_HOME=${JAVA_HOME:-未设置}"
type -a java javac mvn
java -version
javac -version
mvn -version
```
grep无匹配可退出1，不代表故障。java_home -V通常向stderr输出，复制终端文本即可。不要发完整env、配置或凭据，个人目录可脱敏。先核对现有JDK及架构、当前工具路径和Maven JVM；已有正常JDK保留。若ARM机器终端报告x86_64先排查Rosetta。

## B. 仅安装缺少的目标JDK（确认A之后）
先查看，不直接批量升级：
```sh
brew info --cask zulu@8
brew info --cask temurin@21
brew info --cask temurin@25
```
如果缺少且确认合适，再逐条执行（8如已有保留）：
```sh
brew install --cask zulu@8
brew install --cask temurin@21
brew install --cask temurin@25
```
11/17按需，先info再install temurin@11 / temurin@17。27优先官方指定版本PKG；当前未带版本temurin在ARM指向27，但先info确认，不长期依赖其指向。Temurin8 cask为Intel，若用户选择使用，需确认Rosetta及平台，不自动安装。官网PKG选择macOS aarch64 JDK，核对官方SHA-256/签名，按正常安装程序操作；不提交包。安装后/usr/libexec/java_home -V再次盘点，检查默认java/javac/mvn是否改变。不要删除已有环境。

## C. 逐版本确认
```sh
/usr/libexec/java_home -F -v 1.8 --exec java -version
/usr/libexec/java_home -F -v 25 --exec java -version
/usr/libexec/java_home -F -v 25 --exec javac -version
```
有同主版本多个发行商时手动从-V选确切绝对路径；-F不匹配失败而非默认回退。若本机选项不适用，直接用实际路径。示例：
```sh
JDK25=$(/usr/libexec/java_home -F -v 25) && "$JDK25/bin/java" -XshowSettings:properties -version
file "$JDK25/bin/java"
```
先确认JDK25非空且对应Temurin，再执行file及后续实验；不修改JAVA_HOME/PATH。JDK8/11/17/21/27同理，版本参数8用1.8。记录实际完整版本、发行商、os.arch、java.home、编译器。

## D. 编译并运行（从本节目录，或修改源码相对路径）
用临时目录避免写入仓库：
```sh
JDK8=$(/usr/libexec/java_home -F -v 1.8)
JDK25=$(/usr/libexec/java_home -F -v 25)
```
先核对两个非空、路径正确且bin/java及bin/javac可执行，多个同版本需显式选择。然后：
```sh
OUT=$(mktemp -d)
mkdir -p "$OUT/8" "$OUT/25"
"$JDK8/bin/javac" -d "$OUT/8" examples/JdkProbe.java
"$JDK8/bin/java" -cp "$OUT/8" JdkProbe
"$JDK25/bin/java" -cp "$OUT/8" JdkProbe
"$JDK25/bin/javac" -d "$OUT/25" examples/JdkProbe.java
"$JDK25/bin/java" -cp "$OUT/25" JdkProbe
"$JDK25/bin/javap" -v -classpath "$OUT/8" JdkProbe | grep -E 'major version|minor version'
"$JDK25/bin/javap" -v -classpath "$OUT/25" JdkProbe | grep -E 'major version|minor version'
```
预期8产物major52、25默认产物major69，均minor0；25运行8普通产物成功（例程无额外依赖），运行时属性随实际java变化。将其他已装JDK用同样绝对路径编译到不同输出目录，检查55/61/65/71；失败时停止并记录，不要用旧class冒充成功。可选用8运行25产物，预计UnsupportedClassVersionError，详见2.6。不要混用编译器和运行时。临时产物不提交。

## E. 实测边界（2026-12-14）
助手Linux x86_64、Debian OpenJDK 21.0.12.1+1-1-deb13u1-Debian，javac21.0.12.1：同源码javac --release 8 -d <临时输出> JdkProbe.java 成功（8 source/target obsolete警告），java运行输出java.vendor=Debian、java.specification.version=21、java.class.version=65.0、os.arch=amd64、probe=PASS；javap major52/minor0。未在macOS执行安装或java_home命令，未实测真实8/25/27及六版本并存、Maven或IDEA；用户本机验收待确认。用户逐步回传实际输出后更新assessment，不以助手测试代替。

## 用户本机盘点后的调整（2026-12-14）
见[验收记录](assessment.md)。已有原生Zulu8无需重复安装；先运行 `jenv version`、`jenv versions`、`jenv doctor`、`jenv which java`、`jenv which javac`、`jenv commands`，检查已启用插件（如 `ls -1 ~/.jenv/plugins`，以实际JENV_ROOT为准）。仅查询，不修改设置。随后 `brew info --cask temurin@21`、`brew info --cask temurin@25`，确认合适后逐条 `brew install --cask temurin@21`、`brew install --cask temurin@25`。重新盘点并从列表选确切Temurin目录分别运行java/javac，不能只用版本过滤。全局配置、jenv export插件及Maven对齐留至2.2；不卸载Homebrew OpenJDK或原有Oracle/GraalVM。

## 安装后实操补充：确认工具及JEP493（用户已实测）
已确认21/25安装；使用确切系统目录，避免同版本的其他发行版。
```sh
JDK21=/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home
JDK25=/Library/Java/JavaVirtualMachines/temurin-25.jdk/Contents/Home
for JDK in "$JDK21" "$JDK25"; do
    echo "=== $JDK ==="
    "$JDK/bin/java" -version
    "$JDK/bin/javac" -version
    "$JDK/bin/jlink" --version
    file "$JDK/bin/java"
    if [ -d "$JDK/jmods" ]; then
        du -sh "$JDK/jmods"
    else
        echo "jmods absent"
    fi
    du -sh "$JDK/lib/modules" "$JDK"
done
```
预期21有jmods、25无，均能执行开发工具；实际大小以本机为准。可在确认工具后验证25的本地链接能力（目标目录尚不存在）：
```sh
LAB=$(mktemp -d)
"$JDK25/bin/jlink" --add-modules java.base --output "$LAB/runtime25" --verbose && "$LAB/runtime25/bin/java" -version
```
用户已实测从当前运行时镜像链接并成功启动，实际结果见[验收记录](assessment.md)。后续按实际版本名称注册：jenv add "$JDK21"、jenv add "$JDK25"、jenv versions；注册可能产生通用版本别名冲突，不改global/local/shell、不启用export，检查全局仍Zulu8；使用实际生成的发行商完整名称，不猜别名。工具链与JEP493已实测；jenv注册、实际新别名选择及Probe均已实测通过。

### 注册新JDK并保留全局选择（用户已完成）
```sh
jenv add /Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home
jenv add /Library/Java/JavaVirtualMachines/temurin-25.jdk/Contents/Home
jenv versions
jenv version
java -version
```
如通用别名已存在，保留既有别名，不使用force覆盖；检查实际生成的完整别名。下一步用JENV_VERSION=<实际完整别名> jenv which java/javac 及 JENV_VERSION=<实际完整别名> java -version 验证临时选择，不更改全局设置。用户已完成注册，下一步临时选择验证如下。

### 临时选择与多版本编译运行（用户均已实测）
```sh
for V in temurin64-21.0.13.1 temurin64-25.0.5.1; do
    echo "=== $V ==="
    JENV_VERSION="$V" jenv which java
    JENV_VERSION="$V" jenv which javac
    JENV_VERSION="$V" java -version
    JENV_VERSION="$V" javac -version
done
jenv version
java -version
```
预期分别为新Temurin21/25，命令完成后全局仍Zulu8。确认路径后，在仓库根目录执行（若本地尚未同步讲义，先安全检查git status及同步main，不覆盖本地改动）：
```sh
SRC=part01-foundation/chapter02-multi-jdk-environment/lesson02-01/examples/JdkProbe.java
JDK8=$(jenv prefix zulu64-1.8.0.442)
JDK21=/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home
JDK25=/Library/Java/JavaVirtualMachines/temurin-25.jdk/Contents/Home
OUT=$(mktemp -d)
mkdir -p "$OUT/8" "$OUT/21" "$OUT/25"
"$JDK8/bin/javac" -d "$OUT/8" "$SRC" && "$JDK8/bin/java" -cp "$OUT/8" JdkProbe
"$JDK21/bin/javac" -d "$OUT/21" "$SRC" && "$JDK21/bin/java" -cp "$OUT/21" JdkProbe
"$JDK25/bin/javac" -d "$OUT/25" "$SRC" && "$JDK25/bin/java" -cp "$OUT/25" JdkProbe
for V in 8 21 25; do
    echo "=== Class compiled by $V ==="
    "$JDK25/bin/javap" -v -classpath "$OUT/$V" JdkProbe | grep -E 'major version|minor version'
done
"$JDK25/bin/java" -cp "$OUT/8" JdkProbe
```
先确认SRC存在、JDK8解析正确及工具可执行再编译；预期默认major52/65/69、minor0，8产物在25运行本例成功且运行时属性变为25，class本身仍52。若失败停止并保留错误，不将预期写成实测。用户已提交三套JDK编译运行、javap及跨版本结果，均符合预期；详见[验收记录](assessment.md)。用户亦已提交临时选择输出，21/25实际路径、java/javac版本一致，结束后全局Zulu8不变。11/27暂缓安装，17保留已有旧版、按需更新和验证；具体安排见验收记录。本节核心验收通过。
