import Foundation

class AppGroupManager {
    static let shared = AppGroupManager()

    private let defaults = UserDefaults.appGroup

    var apiKey: String {
        defaults.string(forKey: UserDefaults.Keys.apiKey) ?? ""
    }

    var selectedMode: ResponseMode {
        get {
            if let modeString = defaults.string(forKey: UserDefaults.Keys.selectedMode),
               let mode = ResponseMode(rawValue: modeString) {
                return mode
            }
            return .win
        }
        set {
            defaults.set(newValue.rawValue, forKey: UserDefaults.Keys.selectedMode)
        }
    }

    var pettinessLevel: Int {
        get {
            let level = defaults.integer(forKey: UserDefaults.Keys.pettinessLevel)
            return level == 0 ? 5 : level
        }
        set {
            defaults.set(newValue, forKey: UserDefaults.Keys.pettinessLevel)
        }
    }
}
