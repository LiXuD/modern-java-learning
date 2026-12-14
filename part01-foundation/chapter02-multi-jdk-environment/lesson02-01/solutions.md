# 参考答案

1. 答案依本机真实输出而定。uname -m、file实际bin/java和os.arch检查架构；java_home -V盘点注册JDK，type -a检查命令来源，java/javac -version及mvn -version核对当前运行时；IDE下载的JDK或未注册formula另查。安装列表不等于当前选择。
2. Apple Silicon优先原生ARM64，已有可用8先保留，缺8推荐Zulu8原生；Temurin8 cask为Intel并需Rosetta。现代Temurin21/25选aarch64；11/17/27按需。官方包和实际build需核对。
3. 示例预期8默认52.0，25默认69.0；8产物在25运行本例成功，java.class.version随运行环境（8=52.0、25=69.0），javap检查的编译产物版本不变。不可据此保证完整业务兼容或性能。实测必须用户提交。
4. 不删旧JDK、不随意修改全局PATH；用实际绝对路径或java_home -F -v 1.8 --exec运行对应工具，检查旧项目IDE和Maven配置。版本过滤并不保证供应商，多发行版需选明确JDK home；后续2.2进行会话级切换与恢复。
