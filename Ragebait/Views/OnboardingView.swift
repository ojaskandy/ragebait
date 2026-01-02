import SwiftUI

struct OnboardingView: View {
    @AppStorage(UserDefaults.Keys.hasCompletedOnboarding, store: UserDefaults.appGroup)
    private var hasCompletedOnboarding = false
    @State private var apiKey = ""
    @State private var showingAlert = false

    var body: some View {
        VStack(spacing: 30) {
            Text("🔥 Ragebait")
                .font(.system(size: 48, weight: .bold))

            Text("AI-Powered Comeback Generator")
                .font(.title2)
                .foregroundColor(.secondary)

            VStack(alignment: .leading, spacing: 12) {
                Text("Setup Instructions:")
                    .font(.headline)

                InstructionRow(number: "1", text: "Enable the Ragebait keyboard in Settings → Keyboards")
                InstructionRow(number: "2", text: "Grant Full Access for photo analysis")
                InstructionRow(number: "3", text: "Allow Photos access when prompted")
                InstructionRow(number: "4", text: "Take a screenshot of your conversation")
                InstructionRow(number: "5", text: "Switch to Ragebait keyboard and tap ANALYZE")
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(12)

            VStack(alignment: .leading, spacing: 8) {
                Text("Anthropic API Key")
                    .font(.headline)

                SecureField("sk-ant-xxxxx", text: $apiKey)
                    .textFieldStyle(.roundedBorder)
                    .autocapitalization(.none)
                    .autocorrectionDisabled()

                Link("Get API Key →",
                     destination: URL(string: "https://console.anthropic.com")!)
                    .font(.caption)
            }

            Button(action: saveAndContinue) {
                Text("Continue to Settings")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(apiKey.isEmpty ? Color.gray : Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .disabled(apiKey.isEmpty)

            Spacer()
        }
        .padding()
        .alert("API Key Required", isPresented: $showingAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Please enter your Anthropic API key to continue.")
        }
    }

    private func saveAndContinue() {
        guard !apiKey.isEmpty else {
            showingAlert = true
            return
        }

        UserDefaults.appGroup.set(apiKey, forKey: UserDefaults.Keys.apiKey)
        hasCompletedOnboarding = true
    }
}

struct InstructionRow: View {
    let number: String
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Text(number)
                .font(.system(size: 20, weight: .bold))
                .frame(width: 30, height: 30)
                .background(Color.blue.opacity(0.2))
                .clipShape(Circle())

            Text(text)
                .fixedSize(horizontal: false, vertical: true)

            Spacer()
        }
    }
}
