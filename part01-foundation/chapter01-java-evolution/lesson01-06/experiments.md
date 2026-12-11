# 动手实验

从本节目录运行；macOS/Linux shell示例，Windows使用实际路径与等效命令。用户实验可在第02章补做。仅助手Debian OpenJDK21单环境实测；不是六发行版实测。

## 1. 资产识别与单环境冒烟
```sh
java -version
javac -version
java -XshowSettings:properties -version
mkdir -p out8
javac --release 8 -d out8 examples/DistributionProbe.java
java -cp out8 DistributionProbe
javap -v -classpath out8 DistributionProbe
```
JDK8真实编译器不支持--release，直接 javac -d out8 examples/DistributionProbe.java。现代编译器需确认仍支持release8。预期join=A,B、SHA-256固定值与smoke=PASS，javap major52/minor0。不要把java.class.version（运行时版本）和程序class版本混淆。身份信息并不证明合法授权或完整安全基线。

### 助手实际测试（2026-12-11）
Linux amd64，Debian OpenJDK 21.0.12.1+1-1-deb13u1-Debian，javac 21.0.12.1。临时目录同源码执行 --release 8（成功，source/target8 obsolete警告），java运行成功，javap检查成功：
```text
java.version=21.0.12.1
java.runtime.version=21.0.12.1+1-1-deb13u1-Debian
java.vendor=Debian
java.vendor.version=(not provided)
java.vm.name=OpenJDK 64-Bit Server VM
java.vm.vendor=Debian
java.specification.version=21
java.class.version=65.0
os.name=Linux
os.arch=amd64
join=A,B
sha256=ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad
smoke=PASS
  minor version: 0
  major version: 52
```
真实8和25均未安装；此实验不是所有发行商或补丁安全性的证明。测试环境的版本不是建议生产安全基线。

## 2. 同主版本跨发行版对照（未执行）
将实际安装路径分别赋给JDK_A、JDK_B（如Temurin25、Corretto25），尽量对齐补丁基线，不改全局JAVA_HOME。
```sh
"$JDK_A/bin/java" -version
"$JDK_B/bin/java" -version
mkdir -p out25
"$JDK_A/bin/javac" --release 25 -d out25 examples/DistributionProbe.java
"$JDK_A/bin/java" -cp out25 DistributionProbe
"$JDK_B/bin/java" -cp out25 DistributionProbe
"$JDK_A/bin/javap" -v -classpath out25 DistributionProbe
```
预期两者smoke=PASS、major69，身份/构建字段可能不同。记录实际OS、CPU、版本、补丁日期及结果，另可用同一out8产物对照。不能由冒烟测试推断全业务兼容、TLS、GC或性能。

## 3. 许可及来源核验（用户待做）
从发行商官方入口选择实际版本和平台，验证发布的SHA-256或签名。检查下载包名、release、LICENSE/NOTICE/第三方许可和legal（实际目录为准），不要仅看vendor属性。记录原始链接、包摘要、授权条款、内部生产/客户分发用途、支持指标、到期、责任人、核对日期。Docker另查基础OS与嵌套组件；不要提交公司数据。
```sh
# macOS
shasum -a 256 /path/to/downloaded-package
# Linux
sha256sum /path/to/downloaded-package
# 现代JDK实际安装目录
cat "$JDK_A/release"
ls "$JDK_A/legal"
```
预期摘要与可信官方值一致；实际包/签名及许可未验证。

## 4. 选型与迁移
用 [选型模板](selection-matrix.md) 对两家25发行版做文档评估和PoC，未测试填待确认。试点测试功能、TLS/JDBC/Agent、资源限制、性能及回滚。模拟普通内部运行与收费交付两种用途，写出不同许可判断。用户实验完成需要真实输出和评估记录，不以助手实测替代。
