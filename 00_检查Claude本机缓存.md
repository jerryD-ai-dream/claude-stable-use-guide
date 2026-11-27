# 第 0 步　检查和清理 Claude 云端、浏览器与本机数据

先识别电脑的系统和版本，并做一次 Claude 本机只读检查。Windows 查看已安装版本和缓存路径，Mac 查看系统版本、Claude 应用和本机审计结果。卸载过 Claude 的电脑也要查残留缓存。

| 检查结果 | 接下来怎么做 |
| --- | --- |
| Windows 有 Claude 本机缓存 | 按 [Windows 本机清理](claude-cleanup/references/windows-local-cleanup.md) 操作 |
| macOS 有 Claude 本机缓存 | 按本页的 [macOS](#macos) 流程操作 |
| 没有缓存，且没有使用过 Claude 网页或账号 | 直接进入 [01 开通和检查 VPS](01_开通和检查VPS.md) |
| 没有本机缓存，但用过 Claude 网页或账号 | 跳过本机清理，按下方检查云端和浏览器 |
| 找到自定义目录、权限问题或无法确定的路径 | 记录待核对项，再按具体情况处理 |

本机审计可以先做。如果要同时处理三处数据，清理顺序为 **云端 → 浏览器 → 本机**，各处处理后分别复查。

## 1. 云端

1. 打开 Claude 网页版，逐个登录要清理的账号并核对当前工作区。在「聊天与任务」检查聊天记录，在「设置 → 记忆」检查记忆，再检查项目、共享聊天和已发布的内容。
2. 按 [云端清理流程](claude-cleanup/references/cloud-and-browser-cleanup.md#1-清理-claude-云端可见数据) 删除已确认的项目。删除聊天或重置记忆前先核对账号、范围和是否需要导出。只有明确要求注销账号时才走账号删除流程。
3. 删除后刷新，在同一账号和工作区复查列表、记忆与共享状态。无法登录、缺少权限或没有删除入口的项目记为「待处理」。云端验收以账号页面可见结果为准，后台保留期限和例外见 [Anthropic 数据保留说明](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data)。

## 2. 浏览器

1. 完成云端复查后退出 Claude 网页，关闭相关标签页。逐个打开使用过的 Chrome 或 AdsPower 配置文件，在历史和下载记录中筛选 Claude 条目，在站点数据设置中检查并清除 Claude 的 Cookie 和站点存储。
2. 按 [浏览器清理流程](claude-cleanup/references/cloud-and-browser-cleanup.md#2-清理浏览器记录) 处理缓存与同步。检查 Chrome 历史同步，以及 AdsPower 已启用的云端同步和本地快照。若清理选项会影响该配置文件里的其他站点，先确认范围。
3. 回到历史和站点数据设置，用相同条件复查。清理后直接打开 Claude 网页会生成新记录，复查时留在管理页面。

## 3. 本机

完成浏览器复查后，正常退出 Claude Desktop 和 Claude Code。按下面对应系统的步骤检查，只把已确认的可重建缓存移到可恢复位置，再复查路径。

### Windows

打开 [Windows 本机清理](claude-cleanup/references/windows-local-cleanup.md)，从 claude-cleanup 目录运行只读审计。输出包括 Windows 版本、Claude Desktop 版本、Claude Code 状态及缓存路径。确认发现缓存后退出 Claude，再用脚本的 -Apply 模式把缓存移入可恢复备份。审计无缓存和待核对项时，跳过本机清理。


### macOS

1. 在终端运行 sw_vers 查看 macOS 版本。检查「应用程序」中的 Claude Desktop，以及 Claude Code 命令或默认数据目录。如果手册已附带 Mac 脚本，进入手册的 claude-cleanup 文件夹。否则从 [Mac 清理工具原始仓库](https://github.com/markjizhi/claude-anti-ban-stable-use/tree/main/skills/claude-cleanup) 获取该目录，保留其 SKILL.md 和 scripts 子目录。脚本需要 Python 3.10 或更高版本。
2. 先运行下面的只读检查。它列出的项目还可能包括日志等诊断文件。

   ```bash
   python3 scripts/claude_cleanup.py --audit
   ```

3. 未发现缓存时可跳过本机清理。如果只需要清缓存，正常退出 Claude 和 Claude Code 后，只将已确认的缓存移到废纸篓，再复查。脚本的交互式清理范围还包括日志，应先核对清单再决定是否使用。应用本身、登录数据、项目、历史、配置和钥匙串予以保留。

## 完成后

分别记录每个账号和工作区、浏览器配置文件及本机路径的结果。分清「已复查」「没有记录」和「待处理」，记录 Windows 备份或 macOS 废纸篓中仍保留的副本。确认授权范围内的检查完成后，进入 [01 开通和检查 VPS](01_开通和检查VPS.md)。
