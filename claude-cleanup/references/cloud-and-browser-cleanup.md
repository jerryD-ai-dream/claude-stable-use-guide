# Claude 云端与浏览器清理

## 开始前

按用户授权列出要清理的 Claude 账号、工作区、设备和浏览器配置文件。多个账号分别核对当前身份，工作区也逐个查看。只在相应账号里查看和操作用户有权处理的数据。永久删除前说明对象和影响，按操作入口要求确认。用户要保留副本时先导出，导出文件和本机备份留在私有目录。

## 1. 清理 Claude 云端可见数据

1. 在 [Claude 网页版](https://claude.ai/) 打开「聊天与任务（Chats and tasks）」。单条用「⋮ → 删除」；多条用「⋮ → 选择」，勾选目标，只有确认要清空当前列表时才用「全选」。确认后刷新，复查列表和搜索结果；若还有分页、单独列表或工作区，逐一核对。只统计确认清除的记录。 [Claude 聊天删除说明](https://support.claude.com/en/articles/8230524-delete-or-rename-a-conversation)
2. 打开「设置 → 记忆」，旧界面可在「设置 → Your Claude / Capabilities」找记忆管理。要清空记忆时选择「重置记忆」，包括项目记忆。「暂停记忆」保留既有内容。回到设置页复查实际状态。 [Claude 记忆说明](https://support.claude.com/en/articles/11817273-use-claude-s-chat-search-and-memory-to-build-on-previous-context)
3. 检查「项目」中的知识库文件、项目指令和项目内聊天，按授权清除。在适用的分享菜单中将已共享聊天设回私密，已发布的 Artifact 在对应页面取消发布或移除分享权限。有公开链接时，在独立的未登录窗口复核原链接失效。第三方已保存的副本只能由其持有人处理。 [项目与聊天分享](https://support.claude.com/en/articles/9519189-manage-project-visibility-and-sharing) · [Artifact 分享](https://support.claude.com/en/articles/9547008-share-artifacts)
4. 完成后按账号记录聊天、记忆、项目和共享项的结果。对看不到的工作区、仅管理员可操作的内容、界面没有提供删除入口的记录，标为待处理。若用户另行明确要求关闭账号，走官方账号删除流程。 [账号删除说明](https://support.claude.com/en/articles/9028421-delete-your-claude-account)

删除消费版聊天后，历史列表立即移除。Anthropic 说明相关聊天通常在 30 天内从后台存储删除，因政策执行或法律要求可能保留。界面复查只确认账号里可见的结果，后台清除范围和时间以服务方为准。 [Anthropic 数据保留说明](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data) · [删除与例外](https://privacy.claude.com/en/articles/7996878-can-you-delete-data-sent-via-claude)

## 2. 清理浏览器记录

1. 先退出 Claude 网页并关掉相关标签页。逐个打开使用过的 Chrome 或 AdsPower 浏览器配置文件。在「历史记录」搜索 `claude.ai`，也检查已确认访问过的 Anthropic 官网、下载地址和 Claude Code 文档域名，只勾选 Claude 相关条目。需要清下载记录时，另到「下载内容」移除相关条目；下载到磁盘里的文件单独按授权处理。启用了 Chrome 历史同步时，删除会影响同步设备。 [Chrome 历史记录](https://support.google.com/chrome/answer/95589) · [Chrome 浏览数据](https://support.google.com/chrome/answer/2392709)
2. 在「设置 → 隐私和安全」进入站点数据列表，搜索并移除已确认的 Claude 域名及子域名条目。复查对应 Cookie 和站点存储是否已清除。Chrome 的「缓存的图片和文件」是配置文件级的清理选项。确实需要清 HTTP 缓存时，先说明会影响同一配置文件内的其他网站缓存，再按授权选择该类别。 [Chrome 站点数据说明](https://support.google.com/chrome/answer/95647)
3. 在 AdsPower 内逐个检查实际使用过的环境。若启用了同步，在目标环境的「缓存数据」同时检查本机和云端。若启用了本地快照，也确认旧快照是否保有这些数据。AdsPower 的整环境清除可能影响其他网站的登录或记录，只有得到相应范围的授权才使用。无法按站点清除的云端项目或快照标明所处位置和限制。 [AdsPower 缓存数据](https://help.adspower.com/docs/Cache-Data)
4. 重新打开历史和站点数据管理页，用同样的筛选检查一次，并按需要复查其他同步设备。验收时使用管理页，避免访问 Claude 页面而生成新的访问记录。浏览器结果按配置文件记录。Google 搜索活动和账号安全记录属于 Google 账号，分别按相应服务的授权和入口处理。

## 3. 本机清理和验收

完成云端和浏览器步骤后，正常退出 Claude Desktop 和 Claude Code，再按主 Skill 对应系统的步骤检查和清理本机。只将已授权的可重建缓存或诊断数据移入可恢复位置。清理产生的备份、回收站或废纸篓内容应单列，便于知道副本在哪里。

交付时分别记录本机路径、浏览器配置文件和同步状态、Claude 账号与工作区。每项写明「已验证」「待处理」或「无权限查看」。完成标准是授权范围内的可见记录复查通过，仍有保留期限、备份或不可查的项目应明确写出。
