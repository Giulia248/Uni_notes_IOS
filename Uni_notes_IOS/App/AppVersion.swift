import Foundation

/// The app version, read from the bundle. Change `MARKETING_VERSION` in the
/// target's build settings and it updates everywhere.
enum AppVersion {
    static let current: String = {
        let short = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        return short ?? "1.0"
    }()
}
