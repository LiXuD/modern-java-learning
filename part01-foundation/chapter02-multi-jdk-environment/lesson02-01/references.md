# 官方资料（2026-12-14）

- [Adoptium 安装](https://adoptium.net/installation)、[macOS PKG](https://adoptium.net/installation/macOS)、[发布下载](https://adoptium.net/temurin/releases/)、[平台支持](https://adoptium.net/supported-platforms)。
- [Temurin 2026-11-27 更新公告](https://adoptium.net/ja/news/2026/11/eclipse-temurin-8u514-110331-170211-210131-25051-27011-available)：8u514、11.0.33.1、17.0.21.1、21.0.13.1、25.0.5.1、27.0.1.1。近期官方检索确认；未逐平台核实全部最新二进制及签名。旧缓存可能显示更早版本。
- [Homebrew temurin@8](https://formulae.brew.sh/cask/temurin@8)、[temurin@11](https://formulae.brew.sh/cask/temurin@11)、[temurin@17](https://formulae.brew.sh/cask/temurin@17)、[temurin@21](https://formulae.brew.sh/cask/temurin@21)、[temurin@25](https://formulae.brew.sh/cask/temurin@25)、[temurin](https://formulae.brew.sh/cask/temurin)、[zulu@8](https://formulae.brew.sh/cask/zulu@8)、[brew manpage](https://docs.brew.sh/Manpage)。近期cask检索；temurin@25直开失败，搜索索引确认；unversioned temurin直开为旧缓存26，最新索引ARM为27.0.1.1，安装前必须brew info确认，不作为固定27命令。
- [Azul macOS 安装](https://docs.azul.com/core/install/macos)、[Azul 下载](https://www.azul.com/downloads/)、[Apple Rosetta](https://support.apple.com/zh-cn/102527)。
- [Temurin 27 macOS Intel 停止构建](https://adoptium.net/es/news/2026/09/jdk27-macos-x64-removal)、[Temurin 27 发布](https://adoptium.net/zh-CN/news/2026/10/eclipse-temurin-27-available)。
- [Oracle macOS JDK 安装](https://docs.oracle.com/en/java/javase/25/install/installation-jdk-macos.html)：多版本、路径及java_home命令；具体Temurin路径看其官方PKG文档。java_home -F/-V等选项以本机man为准。
- [JVMS 27](https://docs.oracle.com/javase/specs/jvms/se27/html/index.html)、[JVMS 25 §4.1](https://docs.oracle.com/javase/specs/jvms/se25/html/jvms-4.html#jvms-4.1)、[javac25](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javac.html)、[javap25](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javap.html)。Class映射及工具沿用1.1/1.4/1.5已核验内容，并核对27规范入口；本节无新增功能JEP/API。
- 未访问用户本机、未在macOS执行安装；助手单一Linux21环境release8 Probe实测见experiments.md。未执行六版本或跨发行版实测。

2026-12-14用户盘点补充：[jenv官方README](https://github.com/jenv/jenv)（版本选择、doctor、export插件）；[Homebrew Java运行时说明](https://docs.brew.sh/Language-Runtimes-and-Packages)（formula与macOS发现机制）。实际本机配置以用户输出为准，Maven包装器行为尚未单独核验。

2026-12-14 JEP493补充：[Adoptium JDK24 JEP493公告](https://adoptium.net/en-GB/news/2025/08/eclipse-temurin-jdk24-JEP493-enabled)、[Temurin25 GA公告](https://adoptium.net/news/2025/09/eclipse-temurin-25-available/)、[Oracle GraalVM24 Release Notes](https://docs.oracle.com/en/graalvm/jdk/24/docs/release-notes/)、[JEP493](https://openjdk.org/jeps/493)（原页直开失败）、[Homebrew temurin@25](https://formulae.brew.sh/cask/temurin@25)。两篇Adoptium官方正文已打开核对；实际PKG字节数/签名、本机jmods/jlink尚未验证。
