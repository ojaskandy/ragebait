import SwiftUI

struct KeyboardView: View {
    @Binding var selectedMode: ResponseMode
    @Binding var responses: [GeneratedResponse]
    @Binding var isLoading: Bool
    @Binding var errorMessage: String?

    let onAnalyze: () -> Void
    let onSelectResponse: (GeneratedResponse) -> Void

    var body: some View {
        VStack(spacing: 12) {
            // Header
            HStack {
                Text("🔥 Ragebait")
                    .font(.system(size: 18, weight: .bold))

                Spacer()

                ModeToggleView(selectedMode: $selectedMode)
                    .frame(width: 200)
            }
            .padding(.horizontal)

            // Analyze Button
            Button(action: onAnalyze) {
                HStack {
                    if isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    } else {
                        Image(systemName: "camera.viewfinder")
                        Text("ANALYZE SCREENSHOT")
                            .font(.system(size: 16, weight: .bold))
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(isLoading ? Color.gray : Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            .disabled(isLoading)
            .padding(.horizontal)

            // Error Message
            if let error = errorMessage {
                Text(error)
                    .font(.system(size: 14))
                    .foregroundColor(.red)
                    .padding(.horizontal)
            }

            // Responses
            if !responses.isEmpty {
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(responses) { response in
                            ResponseCardView(response: response) {
                                onSelectResponse(response)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
            } else if !isLoading && errorMessage == nil {
                Text("Tap ANALYZE to generate responses")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .frame(maxHeight: .infinity)
            }
        }
        .padding(.vertical)
        .background(Color(UIColor.systemGray6))
    }
}
