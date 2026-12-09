# 存储结构与合法取值

## 先识别用户当前连接的遥控器（不要猜型号）

```bash
defaults read com.zfdang.remote-buddy.fix selectedRemoteProfileID
plutil -extract remoteDeviceProfiles raw -o - \
  ~/Library/Preferences/com.zfdang.remote-buddy.fix.plist | base64 -D
```

输出里取 **与 `selectedRemoteProfileID` 相同 id** 的那个 profile，读它的：

- `model`：型号标识（`rc001` / `rc003` / `chromecast_voice_remote` / `t1_remote` …）
- `lastObservedSystemName`：系统看到的设备名，例如「小米蓝牙语音遥控器」

按 `model` 选设备文档：

| model | 读哪份 |
|---|---|
| `rc001` / `rc003` | `devices/xiaomi.md` |
| `chromecast_voice_remote` | `devices/chromecast-g9n9n.md` |
| `t1_remote` | `devices/t1.md` |
| 其它 / 读不到 / 有多台设备 | **先问用户**，不要默认按小米处理 |

原版配置域用 `com.zfdang.remote-buddy`；如需确认是否在线，可配合
`system_profiler SPBluetoothDataType` 看设备是否仍连接。


## 存储位置

- `remoteDeviceProfiles`: `[{id, model, mappings, gainDB, ...}]`，按 `selectedRemoteProfileID` 选中设备
- `buttonMappings`: 仅在没有选中设备时使用（一般不用改）
- `customApplicationProfiles`: `[{id, displayName, bundleIdentifier, applicationPath, focusStrategy}]`
- `disabledApplicationIntegrations`: 字符串数组，存在即表示这些应用集成被禁用（微信 weChat / claude / chatGPT / deepSeek / workBuddy / antigravity）

写入：`defaults write <域> <键> -data <json utf8 hex>`；读取：`plutil -extract <键> raw -o - <plist> | base64 -D`

## mappings 字段

```
buttonBindings:            { 按钮: 动作字符串 }
buttonShortcuts:           { 按钮: {keyCode, modifierFlagsRawValue, keyLabel} }
secondaryButtonBindings:   { 按钮: { 触发: ConfiguredButtonAction } }
applicationButtonProfiles: { bundleID: { name, buttons: { 按钮: { 触发: ConfiguredButtonAction } } } }
buttonApplicationProfileIDs: { 按钮: 自定义APP的UUID }   // 可选
buttonURLs:                { 按钮: url字符串 }            // 可选，配合 action=openURL
buttonPhraseTexts:         { 按钮: 短语文本 }             // 可选，配合 action=textSnippet
```

`ConfiguredButtonAction`: `{ action, shortcut?, applicationProfileID?, urlString?, phraseText? }`
触发：`singleClick` / `doubleClick` / `longPress`

按钮（小米 RC001/RC003 共 12 个）：
`power up down left right ok back home menu tv volume_up volume_down`
（没有独立的 mute / play_pause 键）

## 常用 action

`returnKey` `shiftReturn` `commandReturn` `escape` `tab` `space` `deleteBackward` `commandDelete`
`arrowUp/Down/Left/Right` `scrollUp/Down` `appSwitcher` `missionControl` `showDesktop`
`playPause` `previousCommandLeft`（上一曲）`nextCommandRight`（下一曲）
`volumeUp/Down/Mute` `spotlight` `focusInput` `contextMenu` `lockScreen` `screenshot`
`customShortcut`（需 shortcut）`openCustomApplication`（需 applicationProfileID）
`openURL`（需 urlString）`textSnippet`（需 phraseText）`disabled` `repeatSingleClick`

## 修饰键 modifierFlagsRawValue（相加）

Command=1048576 · Shift=131072 · Control=262144 · Option=524288 · Fn=8388608
例：Cmd+Shift=1179648，Ctrl=262144

## 常用 keyCode

Return 36 · Tab 48 · Esc 53 · Delete 51 · Space 49
J 38 · R 15 · C 8 · O 31 · G 5 · M 46 · I 34 · D 2 · N 45 · W 13
[ 33 · ] 30 · / 44 · 1 18（Shift+1=!）· 2 19（Shift+2=@）
方向：左 123 右 124 下 125 上 126

## 自定义快捷键示例

Ctrl+J（换行）:
```json
{"action":"customShortcut","shortcut":{"keyCode":38,"modifierFlagsRawValue":262144,"keyLabel":"^j"}}
```

菜单长按输入 `!`:
```json
{"longPress":{"action":"customShortcut","shortcut":{"keyCode":18,"modifierFlagsRawValue":131072,"keyLabel":"!"}}}
```
