# QQ音乐推荐映射（媒体播放布局）

bundle id：`com.tencent.QQMusicMac`

遵循通用媒体习惯（Siri Remote / 电视遥控器 / 车机）：**中间 OK=播放暂停，左右=切歌，上下=列表导航，音量键=音量**。

| 键 | 单击 | 说明 |
|---|---|---|
| **OK** | `playPause` | 播放 / 暂停 |
| **←** | `previousCommandLeft` | 上一曲 |
| **→** | `nextCommandRight` | 下一曲 |
| ↑ / ↓ | 保持方向键 | 列表选择，不要改成切歌 |
| TV | `playPause` | 备用播放/暂停 |
| 菜单 | `disabled` | 播放器里无意义，避免误触 Tab |
| 音量 ± | 系统音量 | 保持 |

```json
"com.tencent.QQMusicMac": {
  "name": "QQ音乐",
  "buttons": {
    "ok":   {"singleClick": {"action": "playPause"}, "longPress": {"action": "disabled"}},
    "left": {"singleClick": {"action": "previousCommandLeft"}},
    "right":{"singleClick": {"action": "nextCommandRight"}},
    "tv":   {"singleClick": {"action": "playPause"}, "doubleClick": {"action": "disabled"}},
    "menu": {"singleClick": {"action": "disabled"}}
  }
}
```

注意：菜单键若不做禁用处理，会继承全局的 Tab，在播放器里没有意义。
