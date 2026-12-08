# ChatGPT 与 Kimi 推荐映射

- ChatGPT：`com.openai.codex`
- Kimi：`com.moonshot.kimichat`

两者都只需要覆盖**换行**：

| 键 | 动作 |
|---|---|
| **OK 长按** | **`shiftReturn`（Shift+Enter 换行）** |

```json
"ok": {"longPress": {"action": "shiftReturn"}}
```

其余沿用全局（OK 短按发送、返回 Esc、方向键、电源退格、菜单 Tab）。

注意：微信是例外，要用 `commandReturn`；终端里的 Claude Code 要用 Ctrl+J；
Claude 桌面版同样是 `shiftReturn`。
