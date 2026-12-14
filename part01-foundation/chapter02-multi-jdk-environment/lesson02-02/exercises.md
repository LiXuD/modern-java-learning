# 实践与思考题

1. 说明JAVA_HOME、PATH、java.home及jenv shim的区别，结合A/B输出解释为何Maven与终端可能不一致。
2. 在临时项目目录local25，shell21，再单次命令选择8；说明每个阶段实际版本以及shell --unset后恢复什么。提交D真实输出。
3. 在0.5.5 zsh启用export后，为什么cd && mvn -version仍不能保证使用新JDK？如何在交互终端与CI脚本可靠验证？提交C/D及Maven实际结果；E为可选。
4. 场景：旧项目8、课程25，存在两家JDK25和Homebrew Maven，设计不影响全局8的方案、团队共享版本文件的限制、回退方法。可结合实验作答，不要求重复2.1知识。项目SDK与toolchain留后续。
验收：A/B/C/D核心实测、思考题理解及恢复；E/F选做、G实际项目配置需用户确认。若用户不希望持久启用插件，可用测试后恢复或显式JAVA_HOME替代，记录实际边界。
