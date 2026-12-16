# 2.2 实践验收记录

2026-12-14 已讲授并归档。2.1核心范围通过，思考题29/30；全局Zulu8、Temurin21/25实测已完成，JAVA_HOME与Maven不一致是既有记录，安装后当前状态待复核。本节仅指导用户执行，不修改本机或项目版本文件。A/B实际输出已提交并验收，后续实验及评分待确认。
- [x] A 本机当前基线及Maven包装器检查（2026-12-16用户实测）
- [x] B Maven显式JAVA_HOME两版本对照（2026-12-16用户实测通过）
- [ ] C export插件启用/新终端验证（或经用户选择测试后恢复/显式配置替代，记录边界）
- [ ] D local/子目录继承/shell/单命令优先级、恢复及JAVA_HOME、Maven实测
- [ ] 思考题与基础理论验收
- [ ] 完整验收
- [ ] E/F选做（不阻塞核心验收）
- [ ] G 真实项目local25配置（需用户决定，不默认写入根.java-version）
第一章理论6/6、完整0/6；第二章理论与完整1/7；11/17/27延期及Docker23.5继续保留。下一步C受控启用export并新开终端验证，后续2.3 IDEA多SDK。

## A 本机基线验收（2026-12-16）
用户真实输出确认jenv 0.5.5，全局和当前均zulu64-1.8.0.442；JENV_VERSION、JAVA_HOME、JDK_HOME未设置；java/javac经shims，jenv which与javahome指向Zulu8注册目录，java 1.8.0_442-b06、javac 1.8.0_442；插件目录无输出。mvn首先命中/opt/homebrew/bin/mvn，另有手动Maven3.6.3；实际Maven3.9.15，JVM为Homebrew OpenJDK25.0.2，aarch64。个人路径省略。

本机包装器第2行（非个人路径）：
```sh
JAVA_HOME="${JAVA_HOME:-/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home}" exec "/opt/homebrew/Cellar/maven/3.9.15/libexec/bin/mvn"  "$@"
```
参数扩展:-在未设或空时采用默认路径，非空则保留值，不验证路径；前置环境赋值传入exec替换后的Maven启动脚本，$@保留参数边界。这与本机默认Maven JVM实测相符，已确认包装器默认选择机制；下游mavenrc等未单独检查。下一步B：显式指定Zulu8和Temurin25分别运行mvn -version，验证实际覆盖和父Shell不变。用户尚未提交B输出，不提前标记通过，不启用export或修改任何本机配置。无新增联网核验；理论/完整验收仍1/7，第一章及延期安排不变。

## B Maven显式JAVA_HOME对照验收（2026-12-16）
用户按上一轮指令执行单命令JAVA_HOME赋值及原环境检查；Maven均为3.9.15，macOS15.8.1/aarch64，UTF-8。实际结果（个人绝对路径省略）：

| 场景 | Maven JVM | vendor | runtime结构 |
| --- | --- | --- | --- |
| 显式Zulu8 | 1.8.0_442 | Azul Systems, Inc. | Contents/Home/jre |
| 显式Temurin25 | 25.0.5.1 | Eclipse Adoptium | Contents/Home |
| 对照结束后默认 | 25.0.2 | Homebrew | Homebrew OpenJDK Contents/Home |

命令结束后JAVA_HOME未设置，jenv version仍全局zulu64-1.8.0.442，java -version仍Zulu8。实际覆盖与A包装器源码一致：非空传入JAVA_HOME优先，未设置时采用默认Homebrew JDK；前置环境赋值只传入该命令及后续子进程，不持久改变父Shell。无需为此重新安装Maven或卸载Homebrew OpenJDK。仅运行-version，不等同项目编译、测试、插件兼容或toolchain验证。未启用export，C/D及理论验收待执行。下一步由用户在测试终端执行jenv enable-plugin export，关闭该终端后新开正常交互终端，检查插件目录、doctor、jenv version、JAVA_HOME/JDK_HOME、javahome、java/javac及mvn版本；若JAVA_HOME为空或路径不一致，保留输出，不盲改启动文件。插件持久注册，影响新加载jenv的会话；恢复时仅撤本次启用的export并新开终端。无本机远程操作或新增联网核验。
