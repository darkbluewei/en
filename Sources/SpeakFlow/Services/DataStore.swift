import Foundation

@MainActor
final class DataStore: ObservableObject {
    @Published var words: [WordItem] = [] { didSet { saveWords() } }
    @Published var stats: LearningStats = LearningStats() { didSet { saveStats() } }
    @Published var aiConfig: AIConfig = AIConfig() { didSet { saveConfig() } }
    @Published var wrongQuestionIDs: [String] = [] { didSet { saveWrongQuestions() } }

    private let appSupportDir: URL
    // Use words_v3.json so rich dictionary fields never conflict with legacy v1/v2 json
    private var wordsURL: URL { appSupportDir.appendingPathComponent("words_v3.json") }
    private var statsURL: URL { appSupportDir.appendingPathComponent("stats.json") }
    private var configURL: URL { appSupportDir.appendingPathComponent("config.json") }
    private var wrongURL: URL { appSupportDir.appendingPathComponent("wrong_questions.json") }

    init() {
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
            ?? FileManager.default.homeDirectoryForCurrentUser
        appSupportDir = base.appendingPathComponent("SpeakFlow", isDirectory: true)
        try? FileManager.default.createDirectory(at: appSupportDir, withIntermediateDirectories: true)
        loadAll()
    }

    var dueWords: [WordItem] {
        words.filter { $0.isDue }.sorted { $0.nextReviewDate < $1.nextReviewDate }
    }

    var masteredCount: Int {
        words.filter { $0.isMastered }.count
    }

    var bookmarkedCount: Int {
        words.filter { $0.isBookmarked }.count
    }

    var dailyWord: WordItem? {
        guard !words.isEmpty else { return nil }
        let dayIndex = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 0
        return words[dayIndex % words.count]
    }

    enum ReviewQuality {
        case forgot
        case fuzzy
        case remembered
    }

    func toggleBookmark(_ word: WordItem) {
        if let idx = words.firstIndex(where: { $0.id == word.id }) {
            words[idx].isBookmarked.toggle()
        }
    }

    func reviewWord(_ word: WordItem, quality: ReviewQuality) {
        guard let idx = words.firstIndex(where: { $0.id == word.id }) else { return }
        var item = words[idx]
        switch quality {
        case .forgot:
            item.repetitions = 0
            item.intervalDays = 0
            item.easeFactor = max(1.3, item.easeFactor - 0.2)
            item.nextReviewDate = Calendar.current.date(byAdding: .minute, value: 10, to: Date()) ?? Date()
        case .fuzzy:
            item.repetitions = max(1, item.repetitions)
            item.intervalDays = item.intervalDays <= 1 ? 1 : max(2, Int(Double(item.intervalDays) * 1.2))
            item.easeFactor = max(1.3, item.easeFactor - 0.05)
            item.nextReviewDate = Calendar.current.date(byAdding: .day, value: item.intervalDays, to: Date()) ?? Date()
            stats.addXP(5)
        case .remembered:
            item.repetitions += 1
            if item.repetitions == 1 { item.intervalDays = 1 }
            else if item.repetitions == 2 { item.intervalDays = 6 }
            else { item.intervalDays = Int(round(Double(item.intervalDays) * item.easeFactor)) }
            item.easeFactor = min(3.0, item.easeFactor + 0.1)
            item.nextReviewDate = Calendar.current.date(byAdding: .day, value: item.intervalDays, to: Date()) ?? Date()
            stats.addXP(10)
        }
        words[idx] = item
        stats.totalReviews += 1
        stats.recordStudyActivity()
    }

    func recordShadowingScore(for word: WordItem?, score: Int) {
        if let word = word, let idx = words.firstIndex(where: { $0.id == word.id }) {
            words[idx].lastScore = score
        }
        stats.recordStudyActivity(score: score)
        if score >= 80 { stats.addXP(15) }
        else if score >= 50 { stats.addXP(8) }
    }

    func markFoundationCompleted(_ id: String) {
        if !stats.completedFoundationIDs.contains(id) {
            stats.completedFoundationIDs.append(id)
            stats.addXP(25)
        }
    }

    func markGrammarCompleted(_ id: String) {
        if !stats.completedGrammarIDs.contains(id) {
            stats.completedGrammarIDs.append(id)
            stats.addXP(30)
        }
    }

    func markScenarioCompleted(_ id: String) {
        if !stats.completedScenarioIDs.contains(id) {
            stats.completedScenarioIDs.append(id)
            stats.addXP(25)
        }
    }

    func recordQuizAnswer(questionID: String, isCorrect: Bool) {
        stats.quizAnsweredCount += 1
        if isCorrect {
            stats.quizCorrectCount += 1
            stats.addXP(10)
            wrongQuestionIDs.removeAll { $0 == questionID }
        } else {
            if !wrongQuestionIDs.contains(questionID) {
                wrongQuestionIDs.append(questionID)
            }
            stats.recordStudyActivity()
        }
    }

    func recordGameScore(game: String, score: Int) {
        switch game {
        case "match": if score > stats.bestMatchScore { stats.bestMatchScore = score }
        case "builder": if score > stats.bestBuilderScore { stats.bestBuilderScore = score }
        case "listening": if score > stats.bestListeningScore { stats.bestListeningScore = score }
        default: break
        }
        stats.addXP(max(10, score / 10))
    }

    func addWord(_ item: WordItem) { words.insert(item, at: 0) }
    func deleteWord(_ item: WordItem) { words.removeAll { $0.id == item.id } }

    func resetProgress() {
        for i in words.indices {
            words[i].intervalDays = 0
            words[i].repetitions = 0
            words[i].easeFactor = 2.5
            words[i].nextReviewDate = Date()
            words[i].lastScore = nil
        }
    }

    func importWords(from url: URL) throws -> Int {
        let data = try Data(contentsOf: url)
        if url.pathExtension.lowercased() == "json" {
            let decoded = try JSONDecoder().decode([WordItem].self, from: data)
            let existing = Set(words.map { $0.word.lowercased() })
            let fresh = decoded.filter { !existing.contains($0.word.lowercased()) }
            words.insert(contentsOf: fresh, at: 0)
            return fresh.count
        } else {
            guard let content = String(data: data, encoding: .utf8) else { return 0 }
            let lines = content.components(separatedBy: .newlines).filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
            let existing = Set(words.map { $0.word.lowercased() })
            var imported = 0
            for line in lines {
                let cols = line.components(separatedBy: ",").map { $0.trimmingCharacters(in: .whitespaces) }
                guard cols.count >= 3, cols[0].lowercased() != "word", !existing.contains(cols[0].lowercased()) else { continue }
                let ex = cols.count > 3 && !cols[3].isEmpty
                    ? [UsageExample(english: cols[3], chinese: cols.count > 4 ? cols[4] : "", context: "导入例句")]
                    : []
                words.insert(WordItem(
                    word: cols[0],
                    phoneticUS: cols.count > 1 ? cols[1] : "",
                    meaning: cols[2],
                    detailedExplanation: cols.count > 5 ? cols[5] : "",
                    examples: ex,
                    category: .custom
                ), at: 0)
                imported += 1
            }
            return imported
        }
    }

    func exportJSON(to url: URL) throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        try encoder.encode(words).write(to: url, options: .atomic)
    }

    private func loadAll() {
        if let data = try? Data(contentsOf: wordsURL),
           let decoded = try? JSONDecoder().decode([WordItem].self, from: data),
           !decoded.isEmpty { words = decoded }
        else { words = SampleWords.initial }

        if let data = try? Data(contentsOf: statsURL),
           let decoded = try? JSONDecoder().decode(LearningStats.self, from: data) { stats = decoded }

        if let data = try? Data(contentsOf: configURL),
           let decoded = try? JSONDecoder().decode(AIConfig.self, from: data) { aiConfig = decoded }

        if let data = try? Data(contentsOf: wrongURL),
           let decoded = try? JSONDecoder().decode([String].self, from: data) { wrongQuestionIDs = decoded }
    }

    private func saveWords() {
        guard !words.isEmpty, let data = try? JSONEncoder().encode(words) else { return }
        try? data.write(to: wordsURL, options: .atomic)
    }

    private func saveStats() {
        if let data = try? JSONEncoder().encode(stats) { try? data.write(to: statsURL, options: .atomic) }
    }

    private func saveConfig() {
        if let data = try? JSONEncoder().encode(aiConfig) { try? data.write(to: configURL, options: .atomic) }
    }

    private func saveWrongQuestions() {
        if let data = try? JSONEncoder().encode(wrongQuestionIDs) { try? data.write(to: wrongURL, options: .atomic) }
    }
}
