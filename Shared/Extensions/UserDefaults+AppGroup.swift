import Foundation

extension UserDefaults {
    static let appGroup = UserDefaults(suiteName: "group.ragebait.shared")!

    enum Keys {
        static let apiKey = "anthropic_api_key"
        static let selectedMode = "selected_mode"
        static let pettinessLevel = "pettiness_level"
        static let hasCompletedOnboarding = "has_completed_onboarding"
    }
}
