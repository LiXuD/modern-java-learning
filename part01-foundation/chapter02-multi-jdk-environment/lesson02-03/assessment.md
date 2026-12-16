# 2.3 验收记录（2026-12-16）
2.1与2.2核心完整验收通过：2.1思考29/30；2.2首次32/40、补充8/10；已启用export并确认precmd边界。全局Zulu8、Temurin21/25及Homebrew Maven3.9.15已验证。当前IDEA具体版本、JBR、SDK列表、Importer/Runner配置未确认。课程讲授及归档完成；用户实际验收尚未开始。
- [ ] A About、已有SDK及终端/IDE配置只读盘点
- [ ] B 注册或复用三套真实JDK，独立IntelliJ构建项目
- [ ] C 三模块SDK、语言/目标、Run JRE、Class头及8产物在25运行
- [ ] D Maven Importer只读辨识、Runner25/8实际对照、Maven产物52（若IDE版本限制则记录证据及合理替代）
- [ ] E 恢复、IDE Terminal与独立Shell对照、边界总结
- [ ] 四道思考题与理论验收
- [ ] 完整验收
- [ ] F选做（非阻塞）
助手样例实测：Linux x86_64 Debian OpenJDK21.0.12.1，javac --release 8与默认21分别成功，运行probe=PASS、java.class.version65.0；class.file.version52.0与65.0，javap验证一致，--release8有obsolete警告；JAVA_HOME=null。未运行真实8/25、Maven、IDEA或macOS实验。无用户本机新配置，未记录个人路径；没有调整根POM、.java-version、真实项目或全局Importer。第一章完整0/6，第二章理论/完整2/7；原11/17/27及Docker延期不变。下一步A，收到版本和实际设置后再指导B。
