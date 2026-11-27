# 第 1 步　开通和检查 VPS

本次使用搬瓦工的美国 VPS。旧稿记载这台 VPS 使用 AlmaLinux 9；原教程的新开机器示例是 Ubuntu 24.04。已有 VPS 可以检查并复用，系统版本用服务器实际回报为准。

## 开通入口

- [搬瓦工官网](https://bandwagonhost.com/)
- [VPS 套餐入口](https://bandwagonhost.com/vps-hosting.php)

新购时先核对机房、周期、费用和续费条件，已有 VPS 可直接从下方检查开始。

## 开通后检查

1. 在服务商控制台确认 VPS 状态为运行中，私下记下公网地址、SSH 端口和登录用户。
2. 在 Windows PowerShell 或 macOS 终端通过 SSH 登录。用 `cat /etc/os-release` 确认 Linux 发行版，检查已有服务和监听端口。
3. 保存现有服务的配置备份。通过服务器上的服务列表或容器列表确认 Xray 的实际运行方式，再决定沿用哪条部署路径。

Docker 是部署方式之一。本机进度表记录过 Windows 安装 Docker Desktop，VPS 是否用容器运行 Xray 仍待在服务器上核实。Windows Claude 的安装独立于 VPS 的部署方式。

下一步进入 [02 核对固定住宅出口](02_核对固定住宅出口.md)。
