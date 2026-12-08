# Claude 桌面版（Code 标签页）推荐映射

bundle id：`com.anthropic.claudefordesktop`，写入 `applicationButtonProfiles` 该键下。

## 推荐方案（已实测）

| 键 | 单击 | 双击 | 长按 |
|---|---|---|---|
| OK | 发送 | **Cmd+Shift+D 查看改动(diff)** | Shift+Enter 换行 |
| ← / → | **上一个 / 下一个会话** | — | — |
| ↑ / ↓ | 滚动聊天 | — | — |
| 返回 | Esc 停止生成 | — | — |
| 主页 | 切换应用 | **Cmd+Shift+I 模型菜单** | **Cmd+Shift+M 权限模式菜单** |
| 菜单 | Tab 接受建议 prompt | **Cmd+N 新会话** | — |
| 电源 | 退格 | — | **Cmd+W 关闭当前会话** |
| TV | — | — | Ctrl+O 切换视图 |

## 要点

- **切会话用 `Cmd+Shift+[` / `Cmd+Shift+]`**（`Ctrl+Tab` 等价），这是"操作左侧会话栏"的官方方式；
  侧边栏没有"聚焦后上下选择"的独立快捷键。
- **桌面版的权限模式是 `Cmd+Shift+M`，不是 Shift+Tab**（Shift+Tab 是 CLI 的行为）。
- 桌面版没有 CLI 的 `Ctrl+G` 外部编辑器，别把终端的键直接搬过来。
- 关闭会话 `Cmd+W` 只是关闭，记录还在侧边栏，不会删数据；停止生成用 Esc。
- 其它快捷键：`Cmd+Shift+B` 浏览器、`Ctrl+\`` 终端、`Cmd+;` side chat、`Cmd+/` 快捷键面板。

## 配置示例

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
