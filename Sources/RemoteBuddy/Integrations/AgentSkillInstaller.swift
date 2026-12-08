import Foundation

/// 把随包分发的 agent skill 安装到 Claude Code 的用户级 skill 目录。
/// 仅打包进 App 不会被 Claude Code 识别，必须在运行时写入 ~/.claude/skills。
enum AgentSkillInstaller {
    static func installIfNeeded() {
        guard let source = Bundle.main.resourceURL?
            .appendingPathComponent("Skills/remote-buddy", isDirectory: true) else { return }
        let fileManager = FileManager.default
        let destination = fileManager.homeDirectoryForCurrentUser
            .appendingPathComponent(".claude/skills/remote-buddy", isDirectory: true)
        // 已存在则跳过，保留用户自己的修改。
        guard !fileManager.fileExists(atPath: destination.path) else { return }
        do {
            try fileManager.createDirectory(
                at: destination.deletingLastPathComponent(),
                withIntermediateDirectories: true
            )
            try fileManager.copyItem(at: source, to: destination)
        } catch {
            AppLogger.shared.write("AGENT SKILL install failed: \(error.localizedDescription)")
        }
    }
}
