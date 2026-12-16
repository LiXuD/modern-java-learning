# 思考题（每题10分，共40分）

1. IDEA About显示JBR21，Project SDK25，某模块SDK8，Application JRE25，终端jenv默认8：哪些进程分别使用哪个版本？为什么不能由其中任一值推断所有其他值？
2. Project SDK25，legacy8 Module SDK8、language8、target8，原生IDE构建。最终普通Class版本应是什么？能否据此断言实际javac是8？说明编译器选项和release边界。
3. Maven Runner25，Importer为Internal JRE，POM release8，Terminal显示Zulu8。分别解释Maven启动JVM、导入环境及编译目标；如何验证实际Runner与Class产物？
4. 一个8银行项目与25课程项目并存，IDEA使用默认JBR。如何设计IDE SDK与jenv配置、共享项目配置、Maven与CI验证及恢复方案？避免修改全局Importer或真实项目，不要求提前配置Toolchains。
实际实验A–E（或版本兼容限制有证据及合理替代）与思考题均需验收；F选做不阻塞。答案独立保存。
