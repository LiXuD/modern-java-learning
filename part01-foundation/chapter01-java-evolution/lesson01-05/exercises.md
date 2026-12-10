# 课后测试

8道选择题，每题12.5分，至少7/8正确达到80分门槛。

1. JDK25 是 LTS，意味着什么？
   - A. 所有特性均已正式
   - B. LTS 是维护策略，仍可能有预览或孵化
   - C. 所有 API 都不可能改变
   - D. 不需要安全补丁
2. Preview 正确含义？
   - A. 尚无实现的草案
   - B. 正式特性的别名
   - C. 已规范和实现、尚未永久定型，显式启用并可能调整或撤回
   - D. 一定在下一个版本正式
3. 用 JDK25 javac 编译依赖25预览语言特性的源码，并在25运行，应怎样做？
   - A. 编译 --release 25 --enable-preview；运行 --enable-preview
   - B. 仅编译启用
   - C. 仅运行启用
   - D. 只加 --add-modules
4. JDK21 预览 class 65.65535 在 JDK25 JVM 上开启预览能否运行？
   - A. 可以，major 更高
   - B. 可以，只需更新补丁
   - C. 可以，因为25为LTS
   - D. 不可以，预览依赖要求同功能版本及显式启用
5. classpath 应用使用 JDK25 Vector API 的典型启用选项？
   - A. -XX:+UnlockExperimentalVMOptions
   - B. --enable-preview
   - C. --add-modules jdk.incubator.vector（编译与运行）
   - D. --release 21
6. String Templates 的旧设计何时撤回？
   - A. 21正式，22废弃
   - B. 21/22预览，23不再提供旧设计
   - C. 25正式
   - D. 所有版本都支持
7. javac 添加 --enable-preview 但普通代码并不依赖预览，是否必然 minor65535？
   - A. 否，普通 class 可以是 minor0
   - B. 是，所有 class 均65535
   - C. 是，仅LTS例外
   - D. minor 永远为0
8. 企业使用预览/孵化特性最合适的策略？
   - A. 默认全局开启
   - B. 只要通过单元测试就无需迁移方案
   - C. 固定旧版永不更新
   - D. 默认正式；试验隔离，例外审批、钉工具链、测试与替代/退出/回滚

## 思考题
1. 一个 JDK21 服务使用 String Templates 编译，产生65.65535 class，团队拟在 JDK25 容器里加 --enable-preview 直接运行旧 jar，或用25 javac --release 21 --enable-preview 重新编译。两种方案是否可行？查哪些官方资料？如何迁移并用至少两项实验验证？
2. 公司计划在 JDK25 使用 ScopedValue、StructuredTaskScope、Vector API 和 Compact Object Headers。分别判断其正式/预览/孵化/产品特性状态、主要使用条件；说明 --enable-preview、--add-modules、-XX:+UnlockExperimentalVMOptions 的职责与边界，并举例如何核验。
3. 你负责10个从JDK8升级25的微服务，开发人员希望统一开启 preview 以方便后续技术探索。是否批准？如何隔离实验、管理依赖和构建/测试/部署、审批例外、制定未来升级退出及回滚计划？如何检查已构建 jar 及运行环境，不把一个检查项当全部证据？

先结论，再官方依据、具体方案与边界。
