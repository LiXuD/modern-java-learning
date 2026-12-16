# 参考答案
1. JBR21运行IDE，Project SDK25为默认，模块8对应编译平台，Application实际JVM25；终端依实际PATH/jenv选8，与GUI无必然同步。编译构建进程/Javac、Importer、Runner需单独查；IDE Terminal新版可能注入项目SDK，仍以实测为准。
2. 一致目标配置下普通52.0；不是实际javac版本证据。IDE原生构建可使用较新构建JDK，并依据Use compiler from module target JDK when possible选择模块javac或交叉编译。language8限制语法，target8约束Class，release用于平台API兼容（9+），不能推定第三方库/行为兼容。
3. Runner25是执行Maven目标的JVM（独立运行配置可能覆盖）；Importer内部JRE用于同步，实际版本需另查；POM release8目标普通52.0，具体编译器依插件/toolchain。通过Maven工具窗口固定help:evaluate查询java.version/java.home及启动命令，clean compile后用25 javap检查target/classes；Terminal mvn不能代表Runner。
4. 保留默认JBR和jenv global8；在各项目配置Project/Module SDK、语言级别、目标、运行配置、Maven Runner与POM，必要时local分别8/25，shell覆盖需注意。真实项目修改须审慎；不统一强制修改Importer/全局环境；分享项目通用配置/POM，勿提交本机绝对SDK路径、个人workspace、凭据或产物。团队统一工具链约定，CI显式安装/校验JDK、构建、测试，后续2.4/2.5；实验后恢复原设置，验证实际JVM和产物。
