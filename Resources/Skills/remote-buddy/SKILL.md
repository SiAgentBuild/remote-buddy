---
name: remote-buddy
description: 配置遥控搭子遥控器的按键映射（单击/双击/长按、全局与按应用覆盖）。当需要设置或调整遥控器按键、生成某应用的映射方案，或修改 mappings 存储时使用。不用于语音输入链路、应用聚焦或驱动故障排查。
---

# 遥控搭子按键映射

## 使用方式

本目录是**通用的按键映射配置指南**，可直接阅读，不依赖任何工具。
**如果你使用 Claude Code**，可任选是否将本目录复制为 `~/.claude/skills/remote-buddy/`
使其成为 skill（已存在则保留你自己的版本，不要覆盖）。
不使用 Claude Code 时，无需任何安装步骤。

## 核心规则

- `buttonBindings` 仅接受动作字符串；对象形式会解码失败并重置配置。
- 自定义快捷键必须嵌套书写：
  `{"action":"customShortcut","shortcut":{"keyCode":N,"modifierFlagsRawValue":M,"keyLabel":"..."}}`，
  不得平铺 `keyCode/modifiers/keyEquivalent`。
- 方向键、电源、音量的长按保留默认 `repeatSingleClick`，不要覆盖。
- 方向键不配置双击：会引入单击判定延迟并抑制连续点击。
- 修改前必须备份 plist，写入后必须读回验证。
- 不 force-push、不改写 Git 历史、不将本地定制提交到上游。

## 配置流程

1. **识别设备**：读取 `selectedRemoteProfileID`，在 `remoteDeviceProfiles` 中取得该设备的
   `model` 与名称（命令见 `reference-schema.md`），按型号选择 `devices/` 文档。
   无法识别、型号未知或存在多台设备时，先向用户确认，不要默认按小米处理。
2. **确认方案**：以 `mappings/default.md` 为基线。用户只需要推荐方案时，直接输出基线，
   不修改配置；用户提出自定义时，仅修改其指定的按键，其余保持基线。
3. **备份并写入**：备份 plist 后退出 App，使用
   `defaults write <域> <键> -data <json utf8 hex>` 写入（Data 为 JSON 的 UTF-8 hex，非 base64）。
4. **验证**：重启 App 并读回配置，确认未被重置或改写；
   必要时检查 `~/Library/Logs/RemoteBuddy/` 中的 `SETTINGS decode_failed`。
5. **交付**：说明最终键位与恢复基线的方法。

## 文档索引

| 文件 | 内容 |
|---|---|
| `reference-schema.md` | 存储结构、合法动作、修饰键与 keyCode、设备识别命令 |
| `devices/<设备>.md` | 设备键位、语音方式、连发与硬件限制；新增设备复制 `_template.md` |
| `apps/<应用>.md` | 各应用推荐映射，与设备无关 |
| `mappings/default.md` | 官方建议基线：全局三档 + 各应用差异 |

设备与应用为两个独立维度，新增设备仅增加 `devices/` 文件，新增应用仅增加 `apps/` 文件。

配置域：原版 `com.zfdang.remote-buddy`，定制版 `com.zfdang.remote-buddy.fix`。

## 打包

`zsh build-buddyfix.sh`：编译、独立命名 BuddyFix/搭子Fix、固定证书签名、安装。
固定证书位于 `~/Library/Application Support/RemoteBuddySigning/`，不要重新生成，
否则输入监控与辅助功能授权失效。
