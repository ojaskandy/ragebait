import UIKit
import SwiftUI
import Photos

class KeyboardViewController: UIInputViewController {

    private var hostingController: UIHostingController<KeyboardView>?
    private var selectedMode: ResponseMode = .win
    private var responses: [GeneratedResponse] = []
    private var isLoading = false
    private var errorMessage: String?

    override func viewDidLoad() {
        super.viewDidLoad()

        // Load saved preferences
        selectedMode = AppGroupManager.shared.selectedMode

        setupKeyboardView()
    }

    private func setupKeyboardView() {
        let keyboardView = KeyboardView(
            selectedMode: Binding(
                get: { self.selectedMode },
                set: { self.selectedMode = $0 }
            ),
            responses: Binding(
                get: { self.responses },
                set: { self.responses = $0 }
            ),
            isLoading: Binding(
                get: { self.isLoading },
                set: { self.isLoading = $0 }
            ),
            errorMessage: Binding(
                get: { self.errorMessage },
                set: { self.errorMessage = $0 }
            ),
            onAnalyze: { [weak self] in
                self?.analyzeScreenshot()
            },
            onSelectResponse: { [weak self] response in
                self?.insertResponse(response)
            }
        )

        let hosting = UIHostingController(rootView: keyboardView)
        hosting.view.backgroundColor = .clear

        addChild(hosting)
        view.addSubview(hosting.view)
        hosting.didMove(toParent: self)

        hosting.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            hosting.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            hosting.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            hosting.view.topAnchor.constraint(equalTo: view.topAnchor),
            hosting.view.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            hosting.view.heightAnchor.constraint(equalToConstant: 350)
        ])

        self.hostingController = hosting
    }

    private func analyzeScreenshot() {
        Task { @MainActor in
            isLoading = true
            errorMessage = nil
            responses = []
            updateView()

            do {
                // Request photo access if needed
                let hasAccess = await PhotosManager.requestAccess()
                guard hasAccess else {
                    errorMessage = "Please enable Photos access in Settings"
                    isLoading = false
                    updateView()
                    return
                }

                // Fetch latest screenshot
                let screenshot = try await PhotosManager.fetchLatestScreenshot()

                // Get API key and settings
                let apiKey = AppGroupManager.shared.apiKey
                guard !apiKey.isEmpty else {
                    errorMessage = "Please set API key in main app"
                    isLoading = false
                    updateView()
                    return
                }

                let pettinessLevel = AppGroupManager.shared.pettinessLevel

                // Call Claude API
                let apiService = ClaudeAPIService(apiKey: apiKey)
                let generatedResponses = try await apiService.generateResponses(
                    screenshot: screenshot,
                    mode: selectedMode,
                    pettinessLevel: pettinessLevel
                )

                responses = generatedResponses

                if responses.isEmpty {
                    errorMessage = "No responses generated. Try again."
                }

            } catch PhotosManager.PhotosError.noScreenshotsFound {
                errorMessage = "No screenshots found. Take a screenshot first!"
            } catch PhotosManager.PhotosError.noPhotosAccess {
                errorMessage = "Photos access denied. Enable in Settings."
            } catch ClaudeAPIService.APIError.invalidAPIKey {
                errorMessage = "Invalid API key. Check settings."
            } catch {
                errorMessage = "Error: \(error.localizedDescription)"
            }

            isLoading = false
            updateView()
        }
    }

    private func insertResponse(_ response: GeneratedResponse) {
        textDocumentProxy.insertText(response.text)

        // Save the selected mode for next time
        AppGroupManager.shared.selectedMode = selectedMode

        // Optional: provide haptic feedback
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
    }

    private func updateView() {
        hostingController?.rootView = KeyboardView(
            selectedMode: Binding(
                get: { self.selectedMode },
                set: { self.selectedMode = $0 }
            ),
            responses: Binding(
                get: { self.responses },
                set: { self.responses = $0 }
            ),
            isLoading: Binding(
                get: { self.isLoading },
                set: { self.isLoading = $0 }
            ),
            errorMessage: Binding(
                get: { self.errorMessage },
                set: { self.errorMessage = $0 }
            ),
            onAnalyze: { [weak self] in
                self?.analyzeScreenshot()
            },
            onSelectResponse: { [weak self] response in
                self?.insertResponse(response)
            }
        )
    }
}
