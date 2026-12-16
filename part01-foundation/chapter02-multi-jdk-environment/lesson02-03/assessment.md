# 2.3 验收记录（2026-12-16）
## 开课时的历史记录

2.1与2.2核心完整验收通过：2.1思考29/30；2.2首次32/40、补充8/10；已启用export并确认precmd边界。全局Zulu8、Temurin21/25及Homebrew Maven3.9.15已验证。当前IDEA具体版本、JBR、SDK列表、Importer/Runner配置未确认。课程讲授及归档完成；用户实际验收尚未开始。
- [x] A1 本机安装、最近启动日志、持久化 SDK 清单与外部交互 shell 盘点
- [x] A2 About、已注册及检测到的 SDK 界面核对。项目及终端配置在隔离工程分项验证
- [ ] B 注册或复用三套真实JDK，独立IntelliJ构建项目
- [ ] C 三模块SDK、语言/目标、Run JRE、Class头及8产物在25运行
- [ ] D Maven Importer只读辨识、Runner25/8实际对照、Maven产物52（若IDE版本限制则记录证据及合理替代）
- [ ] E 恢复、IDE Terminal与独立Shell对照、边界总结
- [ ] 四道思考题与理论验收
- [ ] 完整验收
- [ ] F选做（非阻塞）
助手样例实测：Linux x86_64 Debian OpenJDK21.0.12.1，javac --release 8与默认21分别成功，运行probe=PASS、java.class.version65.0；class.file.version52.0与65.0，javap验证一致，--release8有obsolete警告；JAVA_HOME=null。未运行真实8/25、Maven、IDEA或macOS实验。无用户本机新配置，未记录个人路径；没有调整根POM、.java-version、真实项目或全局Importer。第一章完整0/6，第二章理论/完整2/7；原11/17/27及Docker延期不变。下一步A，收到版本和实际设置后再指导B。

<a id="mac-baseline"></a>
## 2026-12-16 本机实测 · A1

下表来自助手在学习用 Mac 上的只读检查。IDEA 当时未运行，未打开已有工程。最近一次启动日志与当前安装包一致，不能代替学生此次 About 观察。

| 检查项 | 实际证据 | 对下一步的影响 |
| --- | --- | --- |
| 系统与 IDE | macOS 15.8.1 arm64；IntelliJ IDEA 2026.1，IU-261.22158.277 | 使用 2026.1 帮助 |
| IDE 运行时 | 12 月 15 日启动记录与安装包内 JBR 均为 25.0.2+10-b329.72，JetBrains，aarch64，OpenJDK 64-Bit Server VM | 保留 JBR，课程项目另选 Temurin 25 |
| IDEA 已保存 SDK | 2026.1 的 jdk.table.xml 有 zulu-1.8、graalvm-jdk-21、openjdk-17 | 复用 Zulu 8。未见两套 Temurin，界面自动探测列表另查 |
| jenv 0.5.5 | export 已启用，全局 Zulu 8。逐一解析真实 Home，java 与 javac 分别匹配 1.8.0_442、21.0.13.1、25.0.5.1 | 21 和 25 选 Eclipse Adoptium，不按主版本猜发行商 |
| 新建交互式登录 zsh | 提示符出现后 JAVA_HOME 指向 Zulu 8，java 走 shim，javac 8，Homebrew Maven 3.9.15 使用 Azul 8 | 符合 2.2 的刷新时机 |
| 本次非交互命令环境 | JAVA_HOME 为空，java 8，Maven 3.9.15 使用 Homebrew 25.0.2 | 同机不同入口可不同，无法据此判断 IDEA Runner |

### 本机命令行对照（不计入 IDE 操作）

使用本节 SdkProbe，在仓库外分目录编译。各 JDK 默认 javac 编译后用同版本 java 运行，再用 Temurin 25 javap -v 交叉检查。Maven 列使用修订后的示例，每轮新建副本，单次 JAVA_HOME 指定对应 JDK，离线 compile 后运行。

| 运行 JVM | 直接 javac 的 Class | Maven 固定目标的 Class | java.class.version |
| --- | --- | --- | --- |
| Zulu 8 | 52.0 | 52.0 | 52.0 |
| Temurin 21 | 65.0 | 52.0 | 65.0 |
| Temurin 25 | 69.0 | 52.0 | 69.0 |

六次运行均为 probe=PASS。另用 Temurin 25 直接运行 Zulu 8 编译的同一份 Class，仍为 52.0，运行时属性为 69.0，PASS。PASS 表示探针成功读取，版本是否正确需比较数值。

**保留失败证据**　原 POM 在 25 上生成 52.0，在 8 上复现“无效的目标发行版 21”。本机用户设置提供 source/target 21，编译插件实际收到 release=8、source=21、target=21。保持原 POM，仅本次覆盖 source/target 为 8，或仅改用临时空用户设置，两组均生成 52.0 并在 8 上运行通过。修订后的 POM 在原有设置下通过上表三组测试。未写用户设置，未调整 jenv、IDE、真实工程或根构建。

<a id="idea-observed"></a>
## 2026-12-16 用户界面实测 · A2 通过

用户提交的 About 显示 IntelliJ IDEA 2026.1，IU-261.22158.277，JetBrains Runtime 25.0.2+10-b329.72，aarch64，与 A1 一致。已登记的三项为 GraalVM 21.0.7、OpenJDK 17.0.2、Zulu 8u442。另有八条检测候选，其中包括两套课程 Temurin。

| IDEA 候选显示 | 本机复核 | 处理 |
| --- | --- | --- |
| Eclipse Temurin 25.0.5 | temurin-25.jdk 下 java 和 javac 均为 25.0.5.1 | B 用作项目 SDK |
| Eclipse Temurin 21.0.13 | temurin-21.jdk 下 java 和 javac 均为 21.0.13.1 | B 登记，供 C 的 21 模块使用 |
| Homebrew OpenJDK 25.0.2 三项 | java、openjdk、openjdk@25 三条链接经 pwd -P 解析到同一套安装 | 不重复登记 |
| jenv Zulu 8u442 | 真实 Home 与已登记 zulu-1.8 一致 | 复用已有 SDK |

候选名称可省略部分版本号。按发行商、架构和实际 Home 辨认，无需重装。About 只能确认 IDE 自身运行时。未收到随堂题回答，不计分。

**续学位置**　[实验 B](experiments.md#idea-lab)。登记 Temurin 并创建独立工程尚待用户操作。项目与模块配置、Application、IDE Terminal、Importer 和 Runner 分别在 B–E 核验，四道题及综合验收保持待办。
