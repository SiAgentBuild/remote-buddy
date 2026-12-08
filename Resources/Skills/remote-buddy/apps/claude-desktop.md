# Claude 桌面版 推荐映射

bundle id：`com.anthropic.claudefordesktop`

## 与基线的差异

| 键 | 单击 | 双击 | 长按 |
|---|---|---|---|
| ← / → | 上一个 / 下一个会话 | — | — |
| ↑ / ↓ | 滚动聊天 | — | — |
| OK | 发送 | `Cmd+Shift+D` 查看改动 | `Shift+Enter` 换行 |
| 主页 | 切换应用 | `Cmd+Shift+I` 模型菜单 | `Cmd+Shift+M` 权限模式菜单 |
| 菜单 | Tab 接受建议 | `Cmd+N` 新会话 | — |
| 电源 | 退格 | — | `Cmd+W` 关闭当前会话 |
| TV | 同基线 | 同基线 | `Ctrl+O` 切换视图 |

未列出的键继承全局基线。

## 配置片段

```json
"left":  {"singleClick": {"action":"customShortcut","shortcut":{"keyCode":33,"modifierFlagsRawValue":1179648,"keyLabel":"Cmd-Shift-["}}},
"right": {"singleClick": {"action":"customShortcut","shortcut":{"keyCode":30,"modifierFlagsRawValue":1179648,"keyLabel":"Cmd-Shift-]"}}},
"ok":    {"doubleClick": {"action":"customShortcut","shortcut":{"keyCode":4,"modifierFlagsRawValue":1179648,"keyLabel":"Cmd-Shift-D"}},
          "longPress": {"action":"shiftReturn"}},
"home":  {"doubleClick": {"action":"customShortcut","shortcut":{"keyCode":34,"modifierFlagsRawValue":1179648,"keyLabel":"Cmd-Shift-I"}},
          "longPress": {"action":"customShortcut","shortcut":{"keyCode":46,"modifierFlagsRawValue":1179648,"keyLabel":"Cmd-Shift-M"}}},
"menu":  {"doubleClick": {"action":"customShortcut","shortcut":{"keyCode":45,"modifierFlagsRawValue":1048576,"keyLabel":"Cmd-N"}}},
"power": {"longPress": {"action":"customShortcut","shortcut":{"keyCode":13,"modifierFlagsRawValue":1048576,"keyLabel":"Cmd-W"}}}
```

## 配置注意

- 权限模式在桌面版是 `Cmd+Shift+M`，**不是** CLI 的 `Shift+Tab`。
- 桌面版没有 CLI 的 `Ctrl+G` 外部编辑器，不要照搬终端映射。
- `Cmd+W` 仅关闭会话，记录保留在侧边栏；停止生成用 Esc。
