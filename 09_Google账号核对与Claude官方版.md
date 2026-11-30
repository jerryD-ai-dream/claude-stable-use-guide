# 第 9 步　核对 Google 账号并安装 Claude 官方版

按 **核对资格 → 网页发消息 → 官方下载安装 → 桌面会话验收** 执行。已有桌面安装可以复用。

## 核对账号和实际使用地区

1. 如果使用 Gmail，先登录拟使用的 Google 账号，再打开 [Google 服务条款](https://policies.google.com/terms?hl=zh-CN)。确认右上角是正确账号，查看「国家/地区版本」。Google 按自己的规则关联地区，已迁居且信息有误可按官方入口请求更正。 [Google 地区说明](https://policies.google.com/faq?hl=zh-CN)
2. 去 [Anthropic 支持地区名单](https://www.anthropic.com/legal/supported-regions) 核对本人**实际所在地**，并遵循服务的注册验证要求。Google 条款的国家版本和代理出口用于各自的核对，Claude 的资格以 Anthropic 规则为准。实际所在地不在支持名单时，到此停止 Claude 登录和订阅流程。
3. 如缺少邮箱，可在实际符合服务资格时正常创建邮箱，使用本人的真实信息。已有可用邮箱时，可根据 Claude 页面选择 Google 登录或邮件登录。 [Claude 登录说明](https://support.claude.com/en/articles/13189465-log-in-to-your-claude-account)

## 先测 Claude 网页版

用将来在桌面使用的同一账号登录 [Claude 网页版](https://claude.ai/)，发一条简单测试消息，确认收到完整回复。将测试时间、平台和结果记在私有进度。若页面提示地区不可用或账号暂停，先按第 08 步排查。

## 下载并验证官方桌面版

选择自己的操作系统。 [Windows](#windows) · [macOS](#macos)

### Windows

1. 在第 06 步验证过的 AdsPower 环境里打开 [Anthropic 官方下载页](https://claude.com/download)，选 Windows 对应架构。下载后在安装包属性查看数字签名；可用 PowerShell 的 `Get-AuthenticodeSignature -LiteralPath <安装包路径>` 检查，结果应为 `Valid`，签名方为 Anthropic, PBC。
2. 保持第 05 步验证过的 Windows 配置，运行官方安装包。本次从 Anthropic 官方下载，跳过第三方安装包及其签名处理。安装器可能另外下载组件，可在 Clash 的连接列表核对下载域名及代理组。
3. 登录前确认已启用 [第 05 步的 Windows 桌面端分流规则](05_Windows国内外分流.md#补上-windows-claude-桌面端-udp-443-规则)。从开始菜单打开 Claude，在应用里点「开始使用」或「登录」。若应用打开 Chrome，用网页版测试通过的同一账号完成登录。浏览器显示 **Open Claude** 时，点击它返回桌面应用。
4. 在桌面版发一条简短测试消息，同时到 Clash「连接」核对 `claude.exe` 的 TCP 请求是否命中预期代理组。分别记录「浏览器授权成功并返回桌面」「桌面收到完整回复」「桌面连接命中预期代理组」。出现错误时，按 [第 08 步](08_验收与日常排查.md) 处理。
5. 若以后要用桌面 Cowork 处理文件或多步骤工作，按官方说明确认付费计划和 Windows 虚拟机平台。普通桌面聊天直接用 Windows 官方安装包，无需另装 Docker 或 Linux。 [Windows 官方安装要求](https://support.claude.com/en/articles/12622703-deploy-claude-desktop-for-windows)

### macOS

1. 在完成第 06 步验证的 AdsPower 浏览器中打开官方下载页，选择 **macOS**。 [Claude 官方下载](https://claude.com/download)
2. 打开下载的文件，按安装提示完成安装，再从「应用程序」打开 Claude。登录之前先完成上面的网页版测试。 [官方安装说明](https://support.claude.com/en/articles/10065433-install-claude-desktop)
3. 用同一个账号发送测试消息。在 ClashFX 查看实际连接和命中策略，分别记录桌面是否收到回复、会话流量是否走预期路径。

[返回 README 目录](README.md)。
