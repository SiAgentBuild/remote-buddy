# 终端里的 Claude Code（CLI）推荐映射

适用于 Terminal.app / iTerm / Ghostty 中运行 `claude` 的场景。

| 键 | 单击 | 双击 | 长按 |
|---|---|---|---|
| OK | 回车发送 | Ctrl+G 外部编辑器 | **Ctrl+J 换行** |
| 返回 | Esc 打断/拒绝 | Ctrl+C 中断/清空 | Ctrl+R 历史搜索 |
| 主页 | 切换应用 | 调度中心 | **Shift+Tab 循环权限模式** |
| 菜单 | Tab 接受补全 | 右键菜单 | `!` shell 模式 |
| TV | `@` 文件提及 | `/` 斜杠命令 | Ctrl+O transcript 详情 |
| 电源 | 退格 | 删到行首 | 连发 |
| 方向键 | 历史 / 光标 | **不绑（保手感）** | 连发 |
| 音量 ± | 音量 | — | 连发 |

## 关键点

- **换行用 `Ctrl+J`，不要用 Shift+Enter**：Terminal.app 不支持 Shift+Enter，
  只有 iTerm2 / Ghostty / WezTerm / Kitty / Warp 原生支持；Ctrl+J 任何终端都行。
- **Shift+Tab 循环权限模式**是 CLI 的行为（桌面版是 Cmd+Shift+M，别混用）。
- `@` = Shift+2（keyCode 19 + Shift），`!` = Shift+1（18 + Shift），`/` = keyCode 44 无修饰。
- 方向键绑双击会导致单击延迟和连按被吞，**保持不绑**。
- 需要审批/打断时：Esc 拒绝权限、双击 Esc 清空草稿、Ctrl+C 中断。

这些映射建议放在**全局**（buttonBindings / secondaryButtonBindings），
再按应用覆盖微信、QQ音乐、Claude 桌面版的差异。
