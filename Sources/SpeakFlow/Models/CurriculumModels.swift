import Foundation

struct FoundationEntry: Identifiable, Codable, Hashable {
    var id: String = UUID().uuidString
    var display: String
    var english: String
    var phonetic: String
    var meaning: String
    var tip: String
    var usage: String
    var example: String
    var exampleCN: String
    var related: [String]

    enum CodingKeys: String, CodingKey {
        case id, display, english, phonetic, meaning, tip, usage, example, exampleCN, related
    }

    init(
        id: String = UUID().uuidString,
        display: String,
        english: String,
        phonetic: String,
        meaning: String,
        tip: String,
        usage: String,
        example: String,
        exampleCN: String,
        related: [String]
    ) {
        self.id = id
        self.display = display
        self.english = english
        self.phonetic = phonetic
        self.meaning = meaning
        self.tip = tip
        self.usage = usage
        self.example = example
        self.exampleCN = exampleCN
        self.related = related
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = (try? c.decode(String.self, forKey: .id)) ?? UUID().uuidString
        display = (try? c.decode(String.self, forKey: .display)) ?? ""
        english = try c.decode(String.self, forKey: .english)
        phonetic = (try? c.decode(String.self, forKey: .phonetic)) ?? ""
        meaning = try c.decode(String.self, forKey: .meaning)
        tip = (try? c.decode(String.self, forKey: .tip)) ?? ""
        usage = (try? c.decode(String.self, forKey: .usage)) ?? ""
        example = (try? c.decode(String.self, forKey: .example)) ?? ""
        exampleCN = (try? c.decode(String.self, forKey: .exampleCN)) ?? ""
        related = (try? c.decode([String].self, forKey: .related)) ?? []
    }
}

struct FoundationTopic: Identifiable, Codable, Hashable {
    var id: String
    var title: String
    var subtitle: String
    var icon: String
    var usageGuide: String
    var entries: [FoundationEntry]
}

struct GrammarExample: Identifiable, Codable, Hashable {
    var id: String = UUID().uuidString
    var english: String
    var chinese: String

    enum CodingKeys: String, CodingKey { case id, english, chinese }

    init(id: String = UUID().uuidString, english: String, chinese: String) {
        self.id = id; self.english = english; self.chinese = chinese
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = (try? c.decode(String.self, forKey: .id)) ?? UUID().uuidString
        english = try c.decode(String.self, forKey: .english)
        chinese = (try? c.decode(String.self, forKey: .chinese)) ?? ""
    }
}

struct GrammarMistake: Identifiable, Codable, Hashable {
    var id: String = UUID().uuidString
    var wrong: String
    var right: String
    var note: String

    enum CodingKeys: String, CodingKey { case id, wrong, right, note }

    init(id: String = UUID().uuidString, wrong: String, right: String, note: String) {
        self.id = id; self.wrong = wrong; self.right = right; self.note = note
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = (try? c.decode(String.self, forKey: .id)) ?? UUID().uuidString
        wrong = try c.decode(String.self, forKey: .wrong)
        right = try c.decode(String.self, forKey: .right)
        note = (try? c.decode(String.self, forKey: .note)) ?? ""
    }
}

struct GrammarLesson: Identifiable, Codable, Hashable {
    var id: String
    var title: String
    var subtitle: String
    var levelTag: String
    var formula: String
    var explanation: String
    var usagePoints: [String]
    var mistakes: [GrammarMistake]
    var examples: [GrammarExample]
}

struct DialogueLine: Identifiable, Codable, Hashable {
    var id: String = UUID().uuidString
    var speaker: String
    var english: String
    var chinese: String
    var tip: String

    enum CodingKeys: String, CodingKey { case id, speaker, english, chinese, tip }

    init(id: String = UUID().uuidString, speaker: String, english: String, chinese: String, tip: String) {
        self.id = id; self.speaker = speaker; self.english = english; self.chinese = chinese; self.tip = tip
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = (try? c.decode(String.self, forKey: .id)) ?? UUID().uuidString
        speaker = (try? c.decode(String.self, forKey: .speaker)) ?? "A"
        english = try c.decode(String.self, forKey: .english)
        chinese = (try? c.decode(String.self, forKey: .chinese)) ?? ""
        tip = (try? c.decode(String.self, forKey: .tip)) ?? ""
    }
}

struct ScenarioDialogue: Identifiable, Codable, Hashable {
    var id: String
    var title: String
    var subtitle: String
    var icon: String
    var goal: String
    var lines: [DialogueLine]
}

enum QuizType: String, Codable, CaseIterable, Identifiable {
    case multipleChoice = "选择题"
    case fillBlank = "填空题"
    case trueFalse = "判断题"

    var id: String { rawValue }
}

struct QuizQuestion: Identifiable, Codable, Hashable {
    var id: String
    var type: QuizType
    var category: String
    var prompt: String
    var audioText: String?
    var options: [String]
    var correctAnswer: String
    var explanation: String
}

struct SentencePuzzle: Identifiable, Codable, Hashable {
    var id: String = UUID().uuidString
    var chinese: String
    var words: [String]
    var tip: String
}

/// Unified Content Pack JSON for zero-recompile curriculum expansion!
struct ContentPack: Codable {
    var foundation: [FoundationTopic]?
    var grammar: [GrammarLesson]?
    var scenarios: [ScenarioDialogue]?
    var words: [WordItem]?
    var quizzes: [QuizQuestion]?
}
