# 安卓手机 v2rayNG 分流设置

本教程以荣耀手机为例。Chrome 走代理，荣耀自带的蓝色星球浏览器直连命中 `geosite:cn` 的域名，其余被识别为该浏览器的 TCP/UDP 连接由兜底规则拦截。其他应用继续按通用分流规则处理。

## 1. 安装并导入节点

1. 在 [v2rayNG 官方 Releases](https://github.com/2dust/v2rayNG/releases) 下载适合手机的 APK，安装有 `process` 路由字段的版本。按应用界面提示，包名匹配需要 Android 10 或更新版本。
2. 打开 v2rayNG，点右上角 `+`，用已有的节点链接、二维码或订阅导入配置。在首页选中要用的节点。
3. 如果已有可用的路由预设，先保留。下面是在现有规则上增加浏览器分流。

## 2. 启用 Xray TUN 和包名匹配

1. 在 v2rayNG 设置里使用 **VPN 模式**。如果看到 **启用 Hev TUN 功能**，将其关闭，使用 Xray TUN。
2. 开启流量探测（Sniffing）和 **启用 routeOnly**。
3. 在「分应用代理」页保持 **启用分应用**关闭，让两个浏览器的流量都能进入 VPN 参与下面的路由匹配。「绕行模式」在这套配置里也保持关闭。

设置名称随版本可能略有变化，可核对 [v2rayNG 简体中文界面文本](https://github.com/2dust/v2rayNG/blob/master/V2rayNG/app/src/main/res/values-zh-rCN/strings.xml)。

## 3. 确认浏览器的包名

| 应用 | 示例包名 |
| --- | --- |
| Chrome 正式版 | `com.android.chrome` |
| 荣耀自带浏览器（蓝色星球） | `com.hihonor.baidu.browser` |

如果路由编辑页里的「选择包名」列表只有 v2rayNG 和「未知应用」，可去「分应用代理」的应用列表，搜索 `browser`、`br` 或 `chrome`。找到应用后，核对名称下方的包名，再返回路由编辑页手动填入 `process`。这个步骤只需要查看应用信息，包名以自己手机显示的为准。

## 4. 添加并排序路由规则

进入「路由设置」，点 `+` 添加规则，每条填好后点右上角 `✓`。将下表四条放在列表顶部，依次排序并开启开关。域名策略先保留 `AsIs`。

| 顺序 | 备注 | `process` | `domain` | `port` | `network` | `outboundTag` |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 阻断 UDP 443 | 留空 | 留空 | `443` | `udp` | `block` |
| 2 | 荣耀浏览器国内直连 | `com.hihonor.baidu.browser` | `geosite:cn` | 留空 | `tcp,udp` | `direct` |
| 3 | 荣耀浏览器其余拦截 | `com.hihonor.baidu.browser` | 留空 | 留空 | `tcp,udp` | `block` |
| 4 | Chrome 走代理 | `com.android.chrome` | 留空 | 留空 | `tcp,udp` | `proxy` |

表中未列出的匹配字段（如 `ip`、`protocol`）均留空。已有「阻断 UDP 443」规则时，检查它的 `network` 是 `udp`，再移到最上方即可。由于这条规则没有包名条件，它会优先拦截所有进入该路由、目标端口为 `443` 的 UDP 连接。

荣耀的直连规则要排在荣耀的拦截规则前面，并在编辑页确认同时填写了 `process` 和 `domain`。列表摘要可能只显示 `geosite:cn`。Xray 要求同一条规则的条件同时满足，并使用从上到下第一条匹配的规则。把已有的「代理 Google」「绕过中国域名」「绕过中国 IP」等通用规则放在这四条之后。详见 [Xray 路由文档](https://xtls.github.io/config/routing.html)。

## 5. 重连并验证

保存后，回到首页断开并重新连接节点。首次启动时，在安卓的 VPN 授权弹窗中确认。

| 测试 | 预期结果 |
| --- | --- |
| Chrome 打开 [ipify IPv4 检测页](https://api.ipify.org/) | 页面返回一行 IP，应与所选节点的公网出口一致。本次手机实测成功返回了公网 IPv4。 |
| 荣耀浏览器打开一个已确认命中 `geosite:cn` 的常用网站 | 网站应能直连加载。若主页面能打开但图片或登录失败，相关资源也可能需要单独匹配。 |
| 荣耀浏览器打开同一个 ipify 检测页 | 在请求进入 VPN、包名成功识别且未命中直连规则时，应被拦截。 |
| 在 Wi-Fi 和移动数据下分别重复上述测试 | 分别确认两种网络下的表现。 |

应用从 Google Play 下载还是从国内商店下载，与出站规则无关。未单独写包名规则的应用会继续按目的域名、IP 等条件匹配通用规则。要确认某个应用的实际路径，应在该应用发起请求时查看对应的路由日志。浏览器的 IPv4 检测只覆盖这一次网页请求。

## 常见问题

- **荣耀浏览器打不开 `163.com`，但其他国内站点能打开**：先用 Chrome 或在暂停 VPN 时复测同一网址，确认站点可达。若只在荣耀浏览器启用分流时失败，再核对实际访问和跳转的域名是否都命中直连规则。如确认需要单独放行 `163.com` 及其子域名，可以新增「`process` 为荣耀浏览器包名，`domain` 为 `domain:163.com`，`network` 为 `tcp,udp`，出站为 `direct`」的规则，放在荣耀拦截规则前。同一网站用到的其他域名需按实际请求核对。
- **Chrome 报 `DNS_PROBE_FINISHED_NO_INTERNET`**：先断开 VPN，用 Chrome 打开一个平时可访问的网站确认手机能上网，再重连节点重试 ipify。若仍失败，检查节点连通性、Chrome 包名、Xray TUN、`routeOnly` 和规则顺序，每次只改一项再重测。
