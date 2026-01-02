import Foundation

enum EnvConfig {
    private static var envPath: String? {
        Bundle.main.path(forResource: ".env", ofType: nil)
    }

    static var anthropicAPIKey: String {
        // Try environment variables first (for development)
        if let key = ProcessInfo.processInfo.environment["ANTHROPIC_API_KEY"] {
            return key
        }

        // Try .env file
        if let path = envPath,
           let contents = try? String(contentsOfFile: path),
           let key = parseEnvFile(contents, key: "ANTHROPIC_API_KEY") {
            return key
        }

        // Fall back to App Group UserDefaults (set via main app)
        return UserDefaults.appGroup.string(forKey: UserDefaults.Keys.apiKey) ?? ""
    }

    private static func parseEnvFile(_ contents: String, key: String) -> String? {
        let lines = contents.components(separatedBy: .newlines)
        for line in lines {
            let trimmedLine = line.trimmingCharacters(in: .whitespaces)
            // Skip comments and empty lines
            if trimmedLine.isEmpty || trimmedLine.hasPrefix("#") {
                continue
            }
            let parts = trimmedLine.components(separatedBy: "=")
            if parts.count == 2, parts[0].trimmingCharacters(in: .whitespaces) == key {
                return parts[1].trimmingCharacters(in: .whitespaces)
            }
        }
        return nil
    }
}
