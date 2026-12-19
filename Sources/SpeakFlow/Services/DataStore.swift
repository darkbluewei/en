import Foundation

@MainActor
final class DataStore: ObservableObject {
    @Published var words: [WordItem] = [] {
        didSet { saveWords() }
    }
    @Published var stats: LearningStats = LearningStats() {
        didSet { saveStats() }
    }
    @Published var aiConfig: AIConfig = AIConfig() {
        didSet { saveConfig() }
    }

    private let appSupportDir: URL
    private var wordsURL: URL { appSupportDir.appendingPathComponent("words.json") }
    private var statsURL: URL { appSupportDir.appendingPathComponent("stats.json") }
    private var configURL: URL { appSupportDir.appendingPathComponent("config.json") }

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

    // Simplified SM-2 scheduling
    enum ReviewQuality {
        case forgot     // 忘了
        case fuzzy      // 模糊
        case remembered // 记住了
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
        case .remembered:
            item.repetitions += 1
            if item.repetitions == 1 {
                item.intervalDays = 1
            } else if item.repetitions == 2 {
                item.intervalDays = 6
            } else {
                item.intervalDays = Int(round(Double(item.intervalDays) * item.easeFactor))
            }
            item.easeFactor = min(3.0, item.easeFactor + 0.1)
            item.nextReviewDate = Calendar.current.date(byAdding: .day, value: item.intervalDays, to: Date()) ?? Date()
        }

        words[idx] = item
        stats.totalReviews += 1
        stats.recordStudyActivity()
    }

    func recordShadowingScore(for word: WordItem, score: Int) {
        if let idx = words.firstIndex(where: { $0.id == word.id }) {
            words[idx].lastScore = score
        }
        stats.recordStudyActivity(score: score)
    }

    func addWord(_ item: WordItem) {
        words.insert(item, at: 0)
    }

    func deleteWord(_ item: WordItem) {
        words.removeAll { $0.id == item.id }
    }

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
        let ext = url.pathExtension.lowercased()

        if ext == "json" {
            let decoded = try JSONDecoder().decode([WordItem].self, from: data)
            let existing = Set(words.map { $0.word.lowercased() })
            let fresh = decoded.filter { !existing.contains($0.word.lowercased()) }
            words.insert(contentsOf: fresh, at: 0)
            return fresh.count
        } else {
            // Simple CSV: word,phonetic,meaning,exampleSentence,exampleTranslation,spokenTip,category
            guard let content = String(data: data, encoding: .utf8) else { return 0 }
            let lines = content.components(separatedBy: .newlines).filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
            let existing = Set(words.map { $0.word.lowercased() })
            var imported = 0
            for line in lines {
                let cols = line.components(separatedBy: ",").map { $0.trimmingCharacters(in: .whitespaces) }
                guard cols.count >= 3 else { continue }
                if cols[0].lowercased() == "word" { continue }
                if existing.contains(cols[0].lowercased()) { continue }
                let item = WordItem(
                    word: cols[0],
                    phonetic: cols.count > 1 ? cols[1] : "",
                    meaning: cols[2],
                    exampleSentence: cols.count > 3 ? cols[3] : "",
                    exampleTranslation: cols.count > 4 ? cols[4] : "",
                    spokenTip: cols.count > 5 ? cols[5] : "",
                    category: .custom
                )
                words.insert(item, at: 0)
                imported += 1
            }
            return imported
        }
    }

    func exportJSON(to url: URL) throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        let data = try encoder.encode(words)
        try data.write(to: url, options: .atomic)
    }

    // MARK: - Persistence

    private func loadAll() {
        if let data = try? Data(contentsOf: wordsURL),
           let decoded = try? JSONDecoder().decode([WordItem].self, from: data),
           !decoded.isEmpty {
            words = decoded
        } else {
            words = SampleWords.initial
        }

        if let data = try? Data(contentsOf: statsURL),
           let decoded = try? JSONDecoder().decode(LearningStats.self, from: data) {
            stats = decoded
        }

        if let data = try? Data(contentsOf: configURL),
           let decoded = try? JSONDecoder().decode(AIConfig.self, from: data) {
            aiConfig = decoded
        }
    }

    private func saveWords() {
        guard !words.isEmpty else { return }
        if let data = try? JSONEncoder().encode(words) {
            try? data.write(to: wordsURL, options: .atomic)
        }
    }

    private func saveStats() {
        if let data = try? JSONEncoder().encode(stats) {
            try? data.write(to: statsURL, options: .atomic)
        }
    }

    private func saveConfig() {
        if let data = try? JSONEncoder().encode(aiConfig) {
            try? data.write(to: configURL, options: .atomic)
        }
    }
}
