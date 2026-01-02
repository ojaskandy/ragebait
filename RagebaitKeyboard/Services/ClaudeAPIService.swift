import Foundation
import UIKit

class ClaudeAPIService {
    private let apiKey: String
    private let endpoint = "https://api.anthropic.com/v1/messages"
    private let model = "claude-sonnet-4-20250514"

    enum APIError: Error {
        case invalidAPIKey
        case networkError(Error)
        case invalidResponse
        case decodingError(Error)
        case noImageData
    }

    init(apiKey: String) {
        self.apiKey = apiKey
    }

    func generateResponses(
        screenshot: UIImage,
        mode: ResponseMode,
        pettinessLevel: Int
    ) async throws -> [GeneratedResponse] {
        guard !apiKey.isEmpty else {
            throw APIError.invalidAPIKey
        }

        guard let imageData = screenshot.jpegData(compressionQuality: 0.8) else {
            throw APIError.noImageData
        }

        let base64Image = imageData.base64EncodedString()

        let prompt = buildPrompt(mode: mode, pettinessLevel: pettinessLevel)

        let requestBody: [String: Any] = [
            "model": model,
            "max_tokens": 1024,
            "messages": [
                [
                    "role": "user",
                    "content": [
                        [
                            "type": "image",
                            "source": [
                                "type": "base64",
                                "media_type": "image/jpeg",
                                "data": base64Image
                            ]
                        ],
                        [
                            "type": "text",
                            "text": prompt
                        ]
                    ]
                ]
            ]
        ]

        var request = URLRequest(url: URL(string: endpoint)!)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        request.setValue("2023-06-01", forHTTPHeaderField: "anthropic-version")
        request.timeoutInterval = 30
        request.httpBody = try JSONSerialization.data(withJSONObject: requestBody)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw APIError.invalidResponse
        }

        do {
            let apiResponse = try JSONDecoder().decode(ClaudeAPIResponse.self, from: data)
            return parseResponses(from: apiResponse)
        } catch {
            throw APIError.decodingError(error)
        }
    }

    private func buildPrompt(mode: ResponseMode, pettinessLevel: Int) -> String {
        """
        \(mode.systemPrompt)

        Pettiness Level: \(pettinessLevel)/10

        Analyze this conversation screenshot carefully. Generate EXACTLY 3 different response options \
        as a JSON array. Each response should be a single string that can be directly inserted into \
        a text field.

        Requirements:
        - Return ONLY a JSON array of 3 strings, nothing else
        - Each response should be 1-3 sentences max
        - Match the tone/style of the conversation
        - Vary the approach (witty, sarcastic, clever, etc.)
        - Make them progressively more intense

        Format: ["response 1", "response 2", "response 3"]
        """
    }

    private func parseResponses(from apiResponse: ClaudeAPIResponse) -> [GeneratedResponse] {
        guard let textContent = apiResponse.content.first(where: { $0.type == "text" })?.text else {
            return []
        }

        // Try to parse as JSON array
        if let data = textContent.data(using: .utf8),
           let responses = try? JSONDecoder().decode([String].self, from: data) {
            return responses.map { GeneratedResponse(text: $0) }
        }

        // Fallback: split by newlines or return single response
        let lines = textContent.components(separatedBy: .newlines)
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }

        if lines.count >= 3 {
            return Array(lines.prefix(3)).map { GeneratedResponse(text: $0) }
        }

        return [GeneratedResponse(text: textContent)]
    }
}
