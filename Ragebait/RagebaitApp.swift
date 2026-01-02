import SwiftUI

@main
struct RagebaitApp: App {
    @AppStorage(UserDefaults.Keys.hasCompletedOnboarding, store: UserDefaults.appGroup)
    private var hasCompletedOnboarding = false

    var body: some Scene {
        WindowGroup {
            if hasCompletedOnboarding {
                SettingsView()
            } else {
                OnboardingView()
            }
        }
    }
}
