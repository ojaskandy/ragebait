import Foundation

enum ResponseMode: String, Codable {
    case nuclear = "NUCLEAR"
    case win = "WIN"

    var displayName: String {
        switch self {
        case .nuclear:
            return "🔥 NUCLEAR"
        case .win:
            return "✨ WIN"
        }
    }

    var systemPrompt: String {
        switch self {
        case .nuclear:
            return """
            You are a savage comeback generator. Analyze the conversation screenshot and craft \
            BRUTAL, witty, and devastatingly clever responses. Be ruthless but intelligent. \
            The user wants to absolutely destroy their opponent with words.
            """
        case .win:
            return """
            You are a clever comeback generator. Analyze the conversation screenshot and craft \
            SMART, witty, and charming responses that make the user look good without being \
            overly aggressive. Win with intelligence and style.
            """
        }
    }
}
