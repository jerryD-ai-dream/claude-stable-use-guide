# Windows 本机清理

使用当前 Windows 用户，在 claude-cleanup 目录打开 PowerShell。审计和清理使用同一个 [Windows PowerShell 脚本](../scripts/claude_cleanup_windows.ps1)，支持 Windows PowerShell 5.1 和 PowerShell 7。命令中的 RemoteSigned 只用于启动的进程。若组织策略阻止脚本执行，按界面或文件管理器检查并移走已确认的 Claude 专属缓存。

## 先检查

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\scripts\claude_cleanup_windows.ps1
```

脚本默认只读，显示 Windows 版本和内部版本号、已注册的 Claude Desktop 版本、Claude Code 命令或数据目录是否存在，以及已找到的非空缓存路径。即使应用已卸载，也会检查已知位置的残留。看结果里的两个字段：

- **CachePaths** 有项目时，核对路径，按下一节清理；没有项目且 **NeedsReview** 为空，就跳过本机清理。
- **NeedsReview** 有项目时，先核对自定义目录或重定向路径。脚本只自动处理已知的本机目录。

检查范围包括 Claude Desktop 专属目录下的 Cache、Code Cache、GPUCache 和 Shared Dictionary\cache，以及默认 Claude Code 数据目录下的 cache。版本或安装状态未能从系统读取时，仍可按确定的缓存路径判断。

## 清理与恢复

1. 使用 Codex 或普通 PowerShell，确认 Claude Desktop 和 Claude Code 已退出。若当前正在 Claude Code 中，只做审计。
2. 运行以下命令，核对列出的目标，再输入 CONFIRM。

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\scripts\claude_cleanup_windows.ps1 -Apply
```

3. 成功后显示备份的目录数量和 manifest.json 的位置。再运行一次不带 -Apply 的审计，确认原缓存目录已清除。重新打开 Claude 后，应用可能重新生成缓存。

缓存按批次移动到当前用户本机应用数据目录下的 ClaudeCleanupBackups，便于恢复。恢复时先退出 Claude，按 manifest.json 中的 Source 和 Backup 对照移动。若原位置已有新缓存，先备份新缓存再恢复。遇到部分失败，检查清单里每对路径的实际状态再决定如何继续。

该脚本的选择范围是本机缓存。浏览器与云端按[配套流程](cloud-and-browser-cleanup.md)处理。
