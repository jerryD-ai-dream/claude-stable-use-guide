# 第 6 步　配置 AdsPower

我用 AdsPower 的独立浏览器环境访问 Anthropic 官方下载页。这个环境通过 VPS 上的专用 HTTPS 入口使用同一个住宅出站。 [AdsPower 官方下载](https://www.adspower.net/download) · [代理设置说明](https://help.adspower.com/docs/proxy_types)

1. 在已有 VPS 上准备有认证的 HTTPS 入口，使其路由到第 04 步的住宅出站。配置匹配入口主机的可信证书和自动续期，按自己的来源限制访问。
2. 在 AdsPower 选自己的环境，代理类型填 HTTPS，主机填 VPS 的入口主机，端口填该入口的端口，认证填专用账号和密码。配置为直连自己的代理入口时，关闭「使用系统代理连接代理」。
3. 先通过 AdsPower 的代理检测，再在**实际启动的浏览器窗口**访问 [IP 检测页](https://api.ipify.org)，与第 05 步的电脑出口比对。
4. 如需验证其独立性，选择可短暂中断电脑代理的时段，停用 Clash 后在 AdsPower 复测出口，再恢复 Clash。旧部署记录中，这项测试仍返回同一固定出口。

打开国内网页时，用电脑普通浏览器验证第 05 步的分流。AdsPower 独立环境的结果只代表该浏览器窗口。换 Wi‑Fi 后连不上时，先检查入口的来源限制和证书。

下一步进入 [07 安卓与 iPhone 分流](07_安卓与iPhone分流.md)，只做电脑可转到 [08 验收与日常排查](08_验收与日常排查.md)。
