# 第 5 步　电脑国内外分流

选择自己的操作系统。 [Windows](#windows) · [macOS](#macos)

## Windows

搭好 VPS 链路后，先分流，再下载或运行桌面应用。我的 Clash Verge Rev 使用「规则」模式，开启 TUN，系统代理开关在此前检查时为关闭。

### 怎么配

1. 备份当前配置，启用第 04 步导入的节点和住宅代理组。
2. 按优先级放规则。VPS 入口、局域网和回环地址直连；国内域名和大陆目标 IP 直连；其余按住宅代理组处理。
3. 把自己的规则放在最终兜底规则前，确认没有更早的规则命中并改变结果。修改后打开 Clash 连接列表验收。

本机现用配置已核对，国内部分有 `DOMAIN-SUFFIX,cn,DIRECT`、`GEOSITE,cn,DIRECT`、`GEOIP,CN,DIRECT,no-resolve`，最后由 `MATCH,US-Residential` 兜底。代理组名称可以随自己的配置变化。Windows 访问山东省政府指定栏目成功；另用 IP 检测页验证代理出口仍与订单一致。

### Windows Claude 桌面端走哪里

| 请求来源 | 网络路径和验收办法 |
| --- | --- |
| AdsPower 浏览器访问官方下载页 | 使用自己的 HTTPS 入口 → VPS → 住宅出口，见第 06 步 |
| 启动 Windows 安装器后下载组件 | 由 Windows 的 TUN 接管；旧部署记录用安装进程的本地端口匹配到 Clash 连接，`downloads.claude.ai` 命中住宅节点 |
| Claude 桌面端连接 | 由 Windows 的 TUN 接管。按下面的规则拒绝 `claude.exe` 的 UDP 443，再验证重试产生的 TCP 连接命中预期代理组 |

### 补上 Windows Claude 桌面端 UDP 443 规则

此前遗漏了桌面进程的 UDP 443 分流。一次排查中，同一账号在网页版可用，桌面端却提示「Claude 在你所在地区不可用」。当时发现桌面进程有 UDP 443 直连。拦截这类请求并保留现有 TCP 路由后，重新登录成功。这个检查适用于实际所在地符合 [Anthropic 支持地区政策](https://www.anthropic.com/legal/supported-regions) 的用户。

1. 在 Clash Verge Rev 确认当前配置使用「规则」模式且已开启 TUN。备份当前订阅的规则扩展或本地配置。
2. 在当前配置的「规则扩展」将下方规则插到前置规则（`prepend`）。直接维护本地 YAML 时，把示例中的规则行加到已有 `rules:` 列表的前部，放在可能抢先匹配的直连规则和 `MATCH` 之前。已有同一条就核对顺序。 [Mihomo 路由规则](https://wiki.metacubex.one/en/config/rules/)

   ```yaml
   - 'AND,((PROCESS-NAME,claude.exe),(NETWORK,UDP),(DST-PORT,443)),REJECT'
   ```

3. 保存并重新应用配置。这条规则只匹配 `claude.exe` 发往目标端口 443 的 UDP 请求。应用如果改用 TCP，仍按原有规则匹配。保留原来的国内直连、代理组和兜底规则。
4. 完全退出 Claude 桌面端，再打开并按 [第 09 步 Windows 登录与验证](09_Google账号核对与Claude官方版.md#windows) 操作。发送测试消息时，在 Clash「连接」查看进程、协议、命中规则和实际选中的节点。短暂的拒绝记录可到「日志」按测试时间查。若仍看到该进程的 UDP 443 命中直连，先核对规则是否已加载、位置是否靠前，以及日志中的实际进程名是否匹配。

这次已核对本机配置包含该规则，另一次排查中已确认桌面登录成功。登录后发消息时的连接记录仍需补测。浏览器打开登录页时用的是浏览器自己的网络，浏览器若也报错，按 [第 08 步](08_验收与日常排查.md) 单独排查。

## macOS

1. 在 ClashFX 导入第 04 步的配置，确认启用的是自己的住宅代理组。
2. 选择规则模式。确认 VPS 自身、局域网和国内规则匹配直连，其余走住宅代理组。需要接管桌面应用请求时，按提示打开增强模式（TUN）。 [ClashFX 项目说明](https://github.com/Clash-FX/ClashFX)
3. 打开一个国内网站，在连接列表核对实际命中的直连规则。再访问 IP 检测页，确认代理公网出口与第 02 步一致。使用 Claude 桌面端后，再按第 09 步验证真实会话连接。
4. 把 Mac 上的实测现象记录下来。本手册已有的桌面实测记录来自 Windows。

下一步进入 [06 配置 AdsPower](06_配置AdsPower.md)。
