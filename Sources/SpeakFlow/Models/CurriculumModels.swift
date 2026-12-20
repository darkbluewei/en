import Foundation

struct FoundationEntry: Identifiable, Hashable {
    let id = UUID()
    let display: String
    let english: String
    let phonetic: String
    let meaning: String
    let tip: String
    let usage: String
    let example: String
    let exampleCN: String
    let related: [String]
}

struct FoundationTopic: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let icon: String
    let usageGuide: String
    let entries: [FoundationEntry]
}

struct GrammarExample: Identifiable, Hashable {
    let id = UUID()
    let english: String
    let chinese: String
}

struct GrammarMistake: Identifiable, Hashable {
    let id = UUID()
    let wrong: String
    let right: String
    let note: String
}

struct GrammarLesson: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let levelTag: String
    let formula: String
    let explanation: String
    let usagePoints: [String]
    let mistakes: [GrammarMistake]
    let examples: [GrammarExample]
}

struct DialogueLine: Identifiable, Hashable {
    let id = UUID()
    let speaker: String
    let english: String
    let chinese: String
    let tip: String
}

struct ScenarioDialogue: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let icon: String
    let goal: String
    let lines: [DialogueLine]
}

enum QuizType: String, Codable, CaseIterable, Identifiable {
    case multipleChoice = "选择题"
    case fillBlank = "填空题"
    case trueFalse = "判断题"

    var id: String { rawValue }
}

struct QuizQuestion: Identifiable, Codable, Hashable {
    let id: String
    let type: QuizType
    let category: String
    let prompt: String
    let audioText: String?
    let options: [String]
    let correctAnswer: String
    let explanation: String
}

struct SentencePuzzle: Identifiable, Hashable {
    let id = UUID()
    let chinese: String
    let words: [String]
    let tip: String
}
