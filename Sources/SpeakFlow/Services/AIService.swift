import Foundation

enum AIServiceError: LocalizedError {
    case invalidURL
    case notConfigured
    case badStatus(Int, String)
    case emptyResponse

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "API Base URL 格式不正确。"
        case .notConfigured: return "请先在「设置」中配置 API Key（或本地 Ollama 地址）。"
        case .badStatus(let code, let body): return "接口返回错误 (\(code))：\(body.prefix(180))"
        case .emptyResponse: return "模型未返回有效文本。"
        }
    }
}

enum AIService {
    private struct RequestPayload: Encodable {
        struct Msg: Encodable { let role: String; let content: String }
        let model: String
        let messages: [Msg]
        let temperature: Double
    }
    private struct ResponsePayload: Decodable {
        struct Choice: Decodable {
            struct Msg: Decodable { let content: String }
            let message: Msg
        }
        let choices: [Choice]
    }

    static func chat(config: AIConfig, systemPrompt: String, history: [ChatMessage], userMessage: String) async throws -> String {
        guard config.isConfigured else { throw AIServiceError.notConfigured }
        var base = config.baseURL.trimmingCharacters(in: .whitespacesAndNewlines)
        while base.hasSuffix("/") { base.removeLast() }
        guard let url = URL(string: "\(base)/chat/completions") else { throw AIServiceError.invalidURL }

        var msgs: [RequestPayload.Msg] = [.init(role: "system", content: systemPrompt)]
        for item in history.suffix(12) {
            msgs.append(.init(role: item.role == .user ? "user" : "assistant", content: item.content))
        }
        msgs.append(.init(role: "user", content: userMessage))

        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        let key = config.apiKey.trimmingCharacters(in: .whitespacesAndNewlines)
        if !key.isEmpty { req.setValue("Bearer \(key)", forHTTPHeaderField: "Authorization") }
        req.httpBody = try JSONEncoder().encode(RequestPayload(
            model: config.model.trimmingCharacters(in: .whitespacesAndNewlines),
            messages: msgs,
            temperature: 0.7
        ))
        req.timeoutInterval = 30

        let (data, response) = try await URLSession.shared.data(for: req)
        guard let http = response as? HTTPURLResponse else { throw AIServiceError.emptyResponse }
        guard (200...299).contains(http.statusCode) else {
            throw AIServiceError.badStatus(http.statusCode, String(data: data, encoding: .utf8) ?? "")
        }
        let decoded = try JSONDecoder().decode(ResponsePayload.self, from: data)
        guard let text = decoded.choices.first?.message.content.trimmingCharacters(in: .whitespacesAndNewlines), !text.isEmpty else {
            throw AIServiceError.emptyResponse
        }
        return text
    }

    static func testConnection(config: AIConfig) async throws -> String {
        try await chat(config: config, systemPrompt: "Reply with exactly: Connection OK.", history: [], userMessage: "Ping")
    }

    static func generateDialogue(config: AIConfig, words: [String]) async throws -> String {
        let wordList = words.prefix(5).joined(separator: ", ")
        return try await chat(
            config: config,
            systemPrompt: "You are a concise beginner-friendly English speaking coach.",
            history: [],
            userMessage: "Write a simple, natural 4-line English dialogue between A and B using these words: \(wordList), followed by a short Chinese translation."
        )
    }
}
