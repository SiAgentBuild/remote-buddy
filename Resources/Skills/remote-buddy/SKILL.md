---
name: remote-buddy
description: 配置遥控搭子（Remote Buddy / 搭子Fix）的遥控器按键映射。当用户要求设置、修改或推荐小米遥控器（RC001/RC003）等按键、单击/双击/长按动作，或针对某个应用（Claude、微信、QQ音乐、ChatGPT、Kimi、终端等）定制映射时使用。包含存储结构、合法写法、验证方法与各应用最佳方案。
---

# 遥控搭子按键映射

## 工作原理

遥控搭子把蓝牙遥控器按键映射成动作。语音键只负责「语音→文字→当前输入框」，**不是语音命令引擎**。
按键有三档：`singleClick` / `doubleClick` / `longPress`，可按**全局**和**按应用覆盖**两层配置，应用覆盖只写差异，其余继承全局。

## 先读哪份文档

- 修改存储结构、字段、修饰键、keyCode 前 → 读 [reference-schema.md](reference-schema.md)
- 配置某个应用的最佳方案 → 读 `apps/` 下对应文件：
  - [apps/claude-desktop.md](apps/claude-desktop.md)：Claude 桌面版（Code 标签页）
  - [apps/terminal-claude-code.md](apps/terminal-claude-code.md)：终端里的 Claude Code CLI
  - [apps/wechat.md](apps/wechat.md)：微信
  - [apps/qqmusic.md](apps/qqmusic.md)：QQ音乐（媒体播放布局）
  - [apps/chatgpt-kimi.md](apps/chatgpt-kimi.md)：ChatGPT 与 Kimi

## 操作步骤（每次必做）

1. **备份**：`cp ~/Library/Preferences/<域>.plist` 到安全位置；`defaults export <域> backup.xml`
2. 退出 App：`osascript -e 'tell application "BuddyFix" to quit'`（原版为 `Remote Buddy`）
3. 用 `defaults write <域> <键> -data <hex>` 写入（**Data 是 JSON 的 UTF-8 hex，不是 base64**）
4. 重启 App，**读回配置**确认没有被重置或改写成别的结构
5. 需要时看日志：`~/Library/Logs/RemoteBuddy/` 最新文件，找 `SETTINGS decode_failed`

配置域：原版 `com.zfdang.remote-buddy`，定制版 `com.zfdang.remote-buddy.fix`。
主要写 `remoteDeviceProfiles`（数组，按设备 id 选中），其 `mappings` 字段即全部按键配置。

## 铁律（都是踩过的坑）

- `buttonBindings` **只能是动作字符串**，写对象会解码失败并导致配置被重置。
- 自定义快捷键在 `secondaryButtonBindings` 里必须写成
  `{"action":"customShortcut","shortcut":{"keyCode":N,"modifierFlagsRawValue":M,"keyLabel":"..."}}`，
  **不能平铺** `keyCode/modifiers/keyEquivalent`，否则 shortcut 被清空。
- 方向键、电源、音量的长按默认就是 `repeatSingleClick`（持续连发），**不要显式覆盖**。
- **方向键不要绑双击**：绑了双击会让单击多出判定延迟，快速连按还会被吞。
- 改坏配置会被 App 重置成出厂值，所以**必须先备份、写后必读回**。
- 这是用户自己的定制分支，**不要 force-push、不要改写历史、不要顺手提交到上游**。

## 重新打包定制版

`zsh build-buddyfix.sh`（编译→独立名 BuddyFix/搭子Fix→固定证书签名→安装）。
固定证书在 `~/Library/Application Support/RemoteBuddySigning/`，**不要重新生成**，否则权限失效需要重新授权。
