import Foundation

enum WordCategory: String, Codable, CaseIterable, Identifiable {
    case basics = "基础必备"
    case daily = "日常口语"
    case social = "社交表达"
    case work = "职场沟通"
    case travel = "旅行出行"
    case emotion = "情绪与观点"
    case custom = "自定义"

    var id: String { rawValue }
}

enum WordRegister: String, Codable, CaseIterable, Identifiable {
    case casual = "口语随意"
    case neutral = "日常通用"
    case polite = "礼貌客气"
    case professional = "职场专业"
    case formal = "书面正式"

    var id: String { rawValue }
}

struct RelatedExpression: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var english: String
    var meaning: String
    var nuance: String
}

struct UsageExample: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var english: String
    var chinese: String
    var context: String
}

struct WordMistake: Codable, Hashable {
    var wrong: String
    var right: String
    var reason: String
}

struct WordItem: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var word: String
    var phoneticUS: String
    var phoneticUK: String = ""
    var partOfSpeech: String = "短语"
    var meaning: String
    var detailedExplanation: String = ""
    var usage: String = ""
    var scenarios: [String] = []
    var examples: [UsageExample] = []
    var synonyms: [RelatedExpression] = []
    var antonyms: [RelatedExpression] = []
    var spokenTip: String = ""
    var commonMistake: WordMistake? = nil
    var register: WordRegister = .neutral
    var category: WordCategory = .daily
    var isBookmarked: Bool = false

    // Compatibility helpers for views & quick access
    var phonetic: String { phoneticUS }
    var exampleSentence: String { examples.first?.english ?? "" }
    var exampleTranslation: String { examples.first?.chinese ?? "" }

    // Simplified SM-2 spaced repetition state
    var intervalDays: Int = 0
    var easeFactor: Double = 2.5
    var repetitions: Int = 0
    var nextReviewDate: Date = Date()
    var lastScore: Int? = nil

    var isDue: Bool { nextReviewDate <= Date() }
    var isMastered: Bool { repetitions >= 3 && intervalDays >= 6 }
}

struct LearningStats: Codable {
    var totalReviews: Int = 0
    var totalShadowingAttempts: Int = 0
    var recentScores: [Int] = []
    var streakDays: Int = 0
    var lastStudyDateString: String = ""
    var xp: Int = 0
    var completedFoundationIDs: [String] = []
    var completedGrammarIDs: [String] = []
    var completedScenarioIDs: [String] = []
    var quizAnsweredCount: Int = 0
    var quizCorrectCount: Int = 0
    var bestMatchScore: Int = 0
    var bestBuilderScore: Int = 0
    var bestListeningScore: Int = 0

    var level: Int { (xp / 100) + 1 }
    var xpIntoCurrentLevel: Int { xp % 100 }

    var averageScore: Int {
        guard !recentScores.isEmpty else { return 0 }
        return Int(Double(recentScores.reduce(0, +)) / Double(recentScores.count))
    }

    var quizAccuracy: Int {
        guard quizAnsweredCount > 0 else { return 0 }
        return Int(round(Double(quizCorrectCount) / Double(quizAnsweredCount) * 100.0))
    }

    mutating func addXP(_ amount: Int) {
        xp += max(0, amount)
        recordStudyActivity()
    }

    mutating func recordStudyActivity(score: Int? = nil) {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let today = formatter.string(from: Date())

        if lastStudyDateString != today {
            if let yesterday = Calendar.current.date(byAdding: .day, value: -1, to: Date()),
               lastStudyDateString == formatter.string(from: yesterday) {
                streakDays += 1
            } else {
                streakDays = max(1, streakDays == 0 ? 1 : 1)
            }
            lastStudyDateString = today
        }

        if let score = score {
            totalShadowingAttempts += 1
            recentScores.append(score)
            if recentScores.count > 30 {
                recentScores.removeFirst(recentScores.count - 30)
            }
        }
    }
}

struct AIConfig: Codable {
    var baseURL: String = "https://api.openai.com/v1"
    var apiKey: String = ""
    var model: String = "gpt-4o-mini"
    var preferredAccent: String = "en-US"
    var speechRate: Double = 0.46

    var isConfigured: Bool {
        let trimmedURL = baseURL.trimmingCharacters(in: .whitespacesAndNewlines)
        let isLocalOllama = trimmedURL.contains("localhost") || trimmedURL.contains("127.0.0.1")
        return !trimmedURL.isEmpty && (isLocalOllama || !apiKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
    }
}

struct ChatMessage: Identifiable, Codable {
    enum Role: String, Codable {
        case user
        case assistant
        case system
    }

    var id: UUID = UUID()
    var role: Role
    var content: String
    var timestamp: Date = Date()
}

enum PracticeScenario: String, CaseIterable, Identifiable {
    case casual = "日常闲聊"
    case workplace = "职场会议"
    case dining = "餐厅点餐"
    case hotel = "酒店入住"
    case shopping = "购物退换"
    case interview = "求职面试"

    var id: String { rawValue }

    var systemPrompt: String {
        switch self {
        case .casual:
            return "You are a friendly native English speaking partner chatting casually about daily life. Keep replies natural, concise (2-4 sentences). At the end, add a short Chinese coaching note starting with 【表达建议】 if the user's English can sound more natural."
        case .workplace:
            return "You are a supportive English-speaking colleague in a tech/business meeting. Respond professionally and naturally (2-4 sentences). End with a brief Chinese coaching note starting with 【表达建议】 covering grammar or more idiomatic phrasing."
        case .dining:
            return "You are a polite server at a cozy American restaurant. Roleplay ordering food and drinks (2-4 sentences). End with a brief Chinese coaching note starting with 【表达建议】 if helpful."
        case .hotel:
            return "You are a helpful hotel front desk receptionist assisting with check-in and requests (2-4 sentences). End with a brief Chinese coaching note starting with 【表达建议】 if helpful."
        case .shopping:
            return "You are a friendly retail store assistant helping with sizes, prices, and returns (2-4 sentences). End with a brief Chinese coaching note starting with 【表达建议】 if helpful."
        case .interview:
            return "You are a constructive hiring manager conducting a spoken English job interview. Ask one follow-up question at a time (2-4 sentences). End with a brief Chinese coaching note starting with 【表达建议】 to polish the user's answer."
        }
    }
}

struct WordDiffToken: Identifiable {
    enum Status {
        case matched
        case missed
        case extra
    }

    let id = UUID()
    let text: String
    let status: Status
}

enum AppTab: String, CaseIterable, Identifiable {
    case dashboard = "学习首页"
    case foundation = "基础课堂"
    case grammar = "语法用法"
    case scenarios = "场景对话"
    case quiz = "综合练习"
    case study = "今日背词"
    case shadowing = "口语跟读"
    case games = "游戏乐园"
    case aiTutor = "AI 私教"
    case wordBank = "词典词库"
    case stats = "学习统计"
    case settings = "设置"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .dashboard: return "house.fill"
        case .foundation: return "textformat.123"
        case .grammar: return "text.book.closed.fill"
        case .scenarios: return "person.2.wave.2.fill"
        case .quiz: return "checklist.checked"
        case .study: return "rectangle.stack.fill"
        case .shadowing: return "waveform.badge.mic"
        case .games: return "gamecontroller.fill"
        case .aiTutor: return "sparkles.bubble.fill"
        case .wordBank: return "books.vertical.fill"
        case .stats: return "chart.bar.fill"
        case .settings: return "gearshape.fill"
        }
    }
}
