import Foundation

/// The macOS permission that lets Freefall press and type in other apps.
/// macOS 27.3 moved it from Accessibility to "System & App Protection
/// Override" (support.apple.com/149699), and the Accessibility link opens
/// that page. Freefall names the page the user lands on, and says that it can
/// be limited to chosen apps (public #1508).
public enum ControlPermission {
    public static let overrideName = "System & App Protection Override"

    static func movesToOverride(_ v: OperatingSystemVersion) -> Bool {
        v.majorVersion > 27 || (v.majorVersion == 27 && v.minorVersion >= 3)
    }

    /// The name System Settings shows for it on macOS `v`.
    public static func name(_ v: OperatingSystemVersion = ProcessInfo.processInfo.operatingSystemVersion) -> String {
        movesToOverride(v) ? overrideName : "Accessibility"
    }

    /// One line under the permission row, nil where the old name still holds.
    public static func note(_ v: OperatingSystemVersion = ProcessInfo.processInfo.operatingSystemVersion) -> String? {
        guard movesToOverride(v) else { return nil }
        return "在此 macOS 上，Freefall 这类应用的「辅助功能」被称为 \(overrideName)。"
            + "你只能选择 Freefall 可以控制的应用（先询问或随时）"
            + "，而不是「绕过系统保护」。"
    }
}
