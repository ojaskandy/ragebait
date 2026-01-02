import SwiftUI

struct SettingsView: View {
    @AppStorage(UserDefaults.Keys.apiKey, store: UserDefaults.appGroup)
    private var apiKey = ""
    @AppStorage(UserDefaults.Keys.pettinessLevel, store: UserDefaults.appGroup)
    private var pettinessLevel = 5.0

    var body: some View {
        NavigationView {
            Form {
                Section("API Configuration") {
                    SecureField("API Key", text: $apiKey)
                        .autocapitalization(.none)
                        .autocorrectionDisabled()

                    Text("Stored securely in App Group")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Section("Response Settings") {
                    VStack(alignment: .leading) {
                        Text("Pettiness Level: \(Int(pettinessLevel))")
                            .font(.headline)
                        Slider(value: $pettinessLevel, in: 1...10, step: 1)
                        Text("1 = Mild sass, 10 = Nuclear warfare")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }

                Section("How to Use") {
                    VStack(alignment: .leading, spacing: 12) {
                        InstructionRow(
                            number: "1",
                            text: "Go to Settings → General → Keyboard → Keyboards"
                        )
                        InstructionRow(
                            number: "2",
                            text: "Add 'Ragebait' keyboard"
                        )
                        InstructionRow(
                            number: "3",
                            text: "Enable 'Allow Full Access'"
                        )
                        InstructionRow(
                            number: "4",
                            text: "Take a screenshot of your conversation"
                        )
                        InstructionRow(
                            number: "5",
                            text: "Switch to Ragebait keyboard in any app"
                        )
                        InstructionRow(
                            number: "6",
                            text: "Select mode (NUCLEAR/WIN) and tap ANALYZE"
                        )
                    }
                }

                Section {
                    Button("Open Keyboard Settings") {
                        if let url = URL(string: "App-prefs:root=General&path=Keyboard/KEYBOARDS") {
                            UIApplication.shared.open(url)
                        }
                    }
                }
            }
            .navigationTitle("Ragebait Settings")
        }
    }
}
