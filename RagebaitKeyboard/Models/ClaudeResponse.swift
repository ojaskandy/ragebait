import Foundation

struct ClaudeAPIResponse: Codable {
    let id: String
    let type: String
    let role: String
    let content: [Content]
    let model: String
    let stopReason: String?
    let usage: Usage

    struct Content: Codable {
        let type: String
        let text: String?
    }

    struct Usage: Codable {
        let inputTokens: Int
        let outputTokens: Int

        enum CodingKeys: String, CodingKey {
            case inputTokens = "input_tokens"
            case outputTokens = "output_tokens"
        }
    }

    enum CodingKeys: String, CodingKey {
        case id, type, role, content, model, usage
        case stopReason = "stop_reason"
    }
}

struct GeneratedResponse: Identifiable {
    let id = UUID()
    let text: String
}
