# 2.3 IDEA 多 SDK 配置

## 1. 元数据与学习目标
P0，60–90分钟。8/21/25普通正式语言级别，不启用Preview。本节属于IDE配置，无新增JEP/API。理解IDE自身、项目/模块、源语言、目标字节码、编译器、应用运行时、Maven导入/运行及Terminal的边界。
依据2.1、2.2真实输出：macOS15.8.1 ARM64，zsh，jenv0.5.5（Homebrew安装显示0.5.5_2），export启用；全局zulu64-1.8.0.442；Temurin21.0.13.1、25.0.5.1；Maven3.9.15在三套JDK运行验证成功。本机安装为 IDEA 2026.1，Build IU-261.22158.277。最近启动日志为 JBR 25.0.2，已登记 SDK 详见[实测表](assessment.md#mac-baseline)。官方2025.2发布说明已有Java25支持；具体build、菜单及历史预览支持以本机为准，不强制升级。近期IDE文档版本存在差异，不能把2026版新设置当所有旧版都有。

## 2. 旧方案与多环境问题
长期固定JDK8时，Project SDK、模块SDK、目标8及运行时8往往一致；但并非IDE自身必须运行8。现代项目可用JDK25构建8兼容产物，也可在一个IDE工程中放多个独立模块。项目配置、终端jenv和GUI进程是不同层次，已启动的IDE不会因Shell切换而自动重启。
## 3. 配置职责
| 层次 | 作用 | 位置（菜单按版本略有差异） |
| --- | --- | --- |
| Boot Runtime/JBR | IDEA自身运行 | macOS IntelliJ IDEA > About；默认捆绑JBR，保留 |
| SDK注册 | 保存本机JDK路径及标识 | File > Project Structure > Platform Settings > SDKs |
| Project SDK | 项目默认JDK | Project Structure > Project |
| Module SDK | 模块SDK及可见平台库，可继承项目 | Modules > Dependencies |
| Language level | 源语言特性和编辑器辅助，影响编译源级别 | Project / Modules > Sources |
| Target bytecode | 普通Class目标版本，非业务兼容性保证 | Settings > Build, Execution, Deployment > Compiler > Java Compiler |
| Application JRE | 应用Run/Debug实际运行时 | Run > Edit Configurations > Application，JRE及module classpath |
| Maven importer | Maven同步/模型解析进程所用JDK | Settings > Build, Execution, Deployment > Build Tools > Maven > Importing |
| Maven runner | 执行Maven goals的JVM | Maven > Runner；单独Maven运行配置也可覆盖 |
| Maven home | Maven发行版本而非JDK版本 | Maven主页 |
| Terminal | Shell进程、PATH、JAVA_HOME及jenv | Tools > Terminal |

Project SDK25不意味着所有模块的源/目标都是25。Module SDK8与language8及target8是一组一致配置；独立模块不添加25→8反向依赖，不将8模块依赖25产物。语言级别不是完整API约束，source/target不等同release；9+ javac的release用于语言、目标及对应受支持平台API，详见2.5。IDE Java Compiler的release选项默认勾选（官方文档），不要关闭后以通过编译误判兼容性。IDE原生构建与委托Maven构建的配置来源不同，Maven项目以POM及有效模型为准，reload可能重写手动配置；不把IDE生成的.iml当企业构建唯一真相。

## 4. 编译机制与Class版本
JetBrains模块文档说明IDE内部构建选择项目及模块中较新的JDK用于构建过程并可交叉编译；Java Compiler页进一步说明，启用 Use compiler from module target JDK when possible 时，条件允许可选模块SDK的javac，否则使用构建进程JDK的编译器交叉编译。不要绝对化“每个模块一定用自身javac”或“一定全用25 javac”。记录该选项、Use compiler=Javac、release选项、实际构建方式；Class major不能反推实际javac版本。JDK8/21/25普通目标52.0/65.0/69.0；运行时java.class.version来自运行VM，实际Class头由样例自检及javap验证。
Run配置可选择与Module SDK不同的JRE；8产物在25运行预期可行（本例），25产物不能在8 JVM加载，通常UnsupportedClassVersionError；IDE可能先拦截，不把拦截误判为JVM异常。可通过明确Class路径和8绝对路径运行观察真实异常；完整兼容性专题2.6。不要改真实业务项目测试。IDEA Module不是JPMS module-info.java（9+），本节无JPMS。

## 5. Maven与终端
Maven home可选择Bundled、Wrapper或明确安装目录。用户Homebrew3.9.15实际home为/opt/homebrew/Cellar/maven/3.9.15/libexec（不是bin/mvn文件），可先确认稳定的/opt/homebrew/opt/maven/libexec是否存在；实际路径以本机为准。Runner选择已注册Temurin25或Zulu8，Importer是同步环境，JetBrains文档提醒其设置可能影响整个IDE；保留原Importer（通常Internal JRE可用），不为8模块强制设8。POM定义项目模型/编译级别，不代表导入/运行JVM等于POM目标。Maven Run Configuration可覆盖Runner默认；使用无项目java.version属性的示例，执行固定版本help:evaluate查询java.version/java.home/java.vendor，结合IDE运行控制台命令行和Maven输出核验实际启动。Maven目标8与Runner25可以同时存在，本节使用 Maven Compiler Plugin 3.13.0 的默认 javac。JDK 9+ 可用 release，JDK 8 的 javac 不支持 --release，插件在 8 上使用 source/target。原 POM 只给 release 赋值，不能保证外部配置传入的 source/target 也为 8。修订后的示例在插件配置中把两项显式绑定到同一 release 属性，见[本机对照](assessment.md#mac-baseline)。详细toolchain配置下一节。不要盲用JAVA_HOME选项假定GUI继承外部终端。
本次查阅的 IDEA 2026.1 Terminal 和 Terminal settings 帮助未列出 Add project JDK to PATH。若本机没有此项，记录未见即可。若存在，记录开关并检查新会话环境。zsh初始化（包括jenv init和export）又可能覆盖这些值，实际先后顺序必须测量。Terminal设置可能是IDE应用级；先只读检查，不改变真实项目或全局设置。Terminal中mvn与Maven工具窗口是不同执行入口，不以Terminal证明Runner。IDEA新版也可能依据外部版本管理器文件自动配置JDK（文档举SDKMAN!/asdf例），不假定自动识别jenv .java-version。

## 6. 场景与风险
建议独立实验项目 Project SDK25；三个无依赖模块legacy8、modern21、idea-sdk-lab分别设SDK/语言/目标8、21、25；运行配置明确对应SDK。真实旧业务保持8，不批量升级；课程仓库正式根结构留2.7。历史预览可能不被新版IDE编辑器支持，隔离实验继续用真实对应JDK命令行，不能用25执行21预览产物。
使用真实安装根目录（可由jenv prefix后cd -P解析），不要指向shim、bin/java或8内嵌jre；识别供应商/版本，既有SDK若被其他项目引用，不擅自改名/删除。项目级SDK配置和全局SDK注册区分；只新增缺少的条目。保留默认JBR，不执行Choose Boot Java Runtime。用普通Java8兼容SdkProbe读取运行属性和自身Class头，实际输出确认；资源class来自该模块运行类路径，避免同名类混淆，javap二次确认。异常先核对SDK路径、源/目标、Run JRE、是否Maven委托构建及输出目录，使用实验项目Rebuild，不强制清理仓库或删除IDE缓存。

## 7. 实测范围与验收
助手已在Linux x86_64 Debian OpenJDK21.0.12.1对本节源码执行javac --release 8与默认21编译，运行均PASS，程序及javap均分别确认52.0、65.0；release8有obsolete警告，运行时java.class.version均65.0。后续 macOS ARM64 命令行已验证 8/21/25 和 Maven，结果见[验收记录](assessment.md#mac-baseline)。尚未验证 IDE 构建、运行或 Maven 工具窗口。用户按[实验](experiments.md) A–E分步执行，实际输出及设置截图/文字为验收依据，F选做。理论验收另行评分，未实际操作不标记通过。
