# 参考答案
1. PATH查找命令，shim动态选择；JAVA_HOME供外部工具使用且可独立于PATH；java.home是运行时属性，8可为内嵌jre。Homebrew Maven包装器可能在未设JAVA_HOME时使用自身依赖；以本机包装器和mvn -v及显式对照验证，不凭java -version推断。 
2. 通常全局8→local25（子目录继承）→shell21→单命令8→会话21→shell --unset回local25→实验目录local --unset后按祖先/全局选择。JENV_VERSION覆盖local/global；绝对路径独立。真实输出为准。
3. 0.5.5 export zsh钩子是precmd，复合命令中可能尚未刷新。交互分条输入再验证jenv version、JAVA_HOME、java/javac和mvn -v；脚本显式设置经过校验的完整JDK Home及必要PATH（子Shell或单次环境），不依赖提示符。GUI和已启动进程不必继承。 
4. 保留global8，课程local25或单命令/会话选择完整供应商别名；不覆盖旧项目配置，先临时目录验证。共享.java-version要求团队安装同名版本，补丁更新要维护；CI明确供应链、版本和toolchain。恢复只撤本次配置，local --unset仅用于自建目录，shell --unset清会话；插件撤销后新开终端。Maven自身JVM不等于编译目标，IDE独立配置。 
