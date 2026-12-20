import Foundation

@MainActor
final class DataStore: ObservableObject {
    @Published var words: [WordItem] = [] { didSet { saveWords() } }
    @Published var foundationTopics: [FoundationTopic] = [] { didSet { saveFoundation() } }
    @Published var grammarLessons: [GrammarLesson] = [] { didSet { saveGrammar() } }
    @Published var scenarioDialogues: [ScenarioDialogue] = [] { didSet { saveScenarios() } }
    @Published var quizQuestions: [QuizQuestion] = [] { didSet { saveQuizzes() } }

    @Published var stats: LearningStats = LearningStats() { didSet { saveStats() } }
    @Published var aiConfig: AIConfig = AIConfig() { didSet { saveConfig() } }
    @Published var wrongQuestionIDs: [String] = [] { didSet { saveWrongQuestions() } }

    // Cross-module unified navigation state
    @Published var activeTab: AppTab = .dashboard
    @Published var targetWordID: UUID? = nil
    @Published var targetFoundationTopicID: String? = nil
    @Published var targetGrammarLessonID: String? = nil
    @Published var targetScenarioID: String? = nil
    @Published var aiPromptDraft: String? = nil

    private let appSupportDir: URL
    private var wordsURL: URL { appSupportDir.appendingPathComponent("words_v3.json") }
    private var foundationURL: URL { appSupportDir.appendingPathComponent("foundation_v4.json") }
    private var grammarURL: URL { appSupportDir.appendingPathComponent("grammar_v4.json") }
    private var scenariosURL: URL { appSupportDir.appendingPathComponent("scenarios_v4.json") }
    private var quizzesURL: URL { appSupportDir.appendingPathComponent("quizzes_v4.json") }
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

    var dueWords: [WordItem] { words.filter { $0.isDue }.sorted { $0.nextReviewDate < $1.nextReviewDate } }
    var masteredCount: Int { words.filter { $0.isMastered }.count }
    var bookmarkedCount: Int { words.filter { $0.isBookmarked }.count }

    var dailyWord: WordItem? {
        guard !words.isEmpty else { return nil }
        let dayIndex = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 0
        return words[dayIndex % words.count]
    }

    // MARK: - Unified Dynamic Content Pack Import (Zero Recompile!)
    func importContentPack(from url: URL) throws -> String {
        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()

        // 1. Try unified ContentPack object
        if let pack = try? decoder.decode(ContentPack.self, from: data),
           (pack.foundation != nil || pack.grammar != nil || pack.scenarios != nil || pack.words != nil || pack.quizzes != nil) {
            var summary: [String] = []
            if let f = pack.foundation { let n = mergeFoundation(f); summary.append("基础课 \(n) 个") }
            if let g = pack.grammar { let n = mergeGrammar(g); summary.append("语法课 \(n) 节") }
            if let s = pack.scenarios { let n = mergeScenarios(s); summary.append("场景对话 \(n) 套") }
            if let w = pack.words { let n = mergeWords(w); summary.append("词条 \(n) 条") }
            if let q = pack.quizzes { let n = mergeQuizzes(q); summary.append("练习题 \(n) 道") }
            return summary.isEmpty ? "未识别到新内容。" : "已导入/更新：" + summary.joined(separator: "、")
        }

        // 2. Try single-module arrays
        if let f = try? decoder.decode([FoundationTopic].self, from: data), !f.isEmpty {
            return "已导入/更新 \(mergeFoundation(f)) 个基础课堂主题。"
        }
        if let g = try? decoder.decode([GrammarLesson].self, from: data), !g.isEmpty {
            return "已导入/更新 \(mergeGrammar(g)) 节语法课程。"
        }
        if let s = try? decoder.decode([ScenarioDialogue].self, from: data), !s.isEmpty {
            return "已导入/更新 \(mergeScenarios(s)) 套场景对话。"
        }
        if let q = try? decoder.decode([QuizQuestion].self, from: data), !q.isEmpty {
            return "已导入/更新 \(mergeQuizzes(q)) 道练习题。"
        }
        if let w = try? decoder.decode([WordItem].self, from: data), !w.isEmpty {
            return "已导入 \(mergeWords(w)) 条新词条。"
        }

        throw NSError(domain: "SpeakFlow", code: 1, userInfo: [NSLocalizedDescriptionKey: "JSON 格式不匹配，请使用标准课程包或模块数组格式。"])
    }

    private func mergeFoundation(_ items: [FoundationTopic]) -> Int {
        for item in items {
            if let idx = foundationTopics.firstIndex(where: { $0.id == item.id }) { foundationTopics[idx] = item }
            else { foundationTopics.append(item) }
        }
        return items.count
    }

    private func mergeGrammar(_ items: [GrammarLesson]) -> Int {
        for item in items {
            if let idx = grammarLessons.firstIndex(where: { $0.id == item.id }) { grammarLessons[idx] = item }
            else { grammarLessons.append(item) }
        }
        return items.count
    }

    private func mergeScenarios(_ items: [ScenarioDialogue]) -> Int {
        for item in items {
            if let idx = scenarioDialogues.firstIndex(where: { $0.id == item.id }) { scenarioDialogues[idx] = item }
            else { scenarioDialogues.append(item) }
        }
        return items.count
    }

    private func mergeQuizzes(_ items: [QuizQuestion]) -> Int {
        for item in items {
            if let idx = quizQuestions.firstIndex(where: { $0.id == item.id }) { quizQuestions[idx] = item }
            else { quizQuestions.append(item) }
        }
        return items.count
    }

    private func mergeWords(_ items: [WordItem]) -> Int {
        let existing = Set(words.map { $0.word.lowercased() })
        let fresh = items.filter { !existing.contains($0.word.lowercased()) }
        words.insert(contentsOf: fresh, at: 0)
        return fresh.count
    }

    func resetBuiltInCurriculum() {
        foundationTopics = FoundationData.topics
        grammarLessons = GrammarData.lessons
        scenarioDialogues = ScenarioData.dialogues
        quizQuestions = QuizData.allQuestions
    }

    // MARK: - Cross-Module Navigation Helpers
    func openWordInDictionary(_ word: WordItem) { targetWordID = word.id; activeTab = .wordBank }
    func openWordInShadowing(_ word: WordItem) { targetWordID = word.id; activeTab = .shadowing }
    func openFoundation(topicID: String) { targetFoundationTopicID = topicID; activeTab = .foundation }
    func openGrammar(lessonID: String) { targetGrammarLessonID = lessonID; activeTab = .grammar }
    func openScenario(scenarioID: String) { targetScenarioID = scenarioID; activeTab = .scenarios }
    func askAITutor(about word: WordItem) {
        aiPromptDraft = "请用「\(word.word)」（\(word.meaning)）帮我写一段 4 句日常英文对话，并逐句翻译和讲解用法。"
        activeTab = .aiTutor
    }

    // MARK: - Cross-Module Matching Helpers
    func matchingWord(for english: String) -> WordItem? {
        let key = english.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        return words.first { $0.word.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() == key }
    }

    func relatedWords(for dialogue: ScenarioDialogue) -> [WordItem] {
        let combined = dialogue.lines.map { $0.english.lowercased() }.joined(separator: " ")
        return words.filter { item in
            let w = item.word.lowercased()
            return w.count >= 3 && combined.contains(w)
        }.prefix(8).map { $0 }
    }

    func relatedFoundationTopic(for word: WordItem) -> FoundationTopic? {
        let w = word.word.lowercased()
        for topic in foundationTopics {
            if topic.entries.contains(where: { $0.english.lowercased() == w || w.contains($0.english.lowercased()) }) {
                return topic
            }
        }
        return nil
    }

    func relatedGrammarLesson(for word: WordItem) -> GrammarLesson? {
        let text = (word.word + " " + word.usage + " " + word.exampleSentence).lowercased()
        if text.contains("could") || text.contains("would") || word.register == .polite {
            return grammarLessons.first { $0.id == "modal-polite-requests" }
        }
        if text.contains("monday") || text.contains("wednesday") || text.contains("february") || text.contains("o'clock") {
            return grammarLessons.first { $0.id == "prepositions-in-on-at" }
        }
        if text.contains("yesterday") || text.contains("last night") {
            return grammarLessons.first { $0.id == "past-simple" }
        }
        if text.contains("what ") || text.contains("where ") || text.contains("how ") {
            return grammarLessons.first { $0.id == "wh-questions" }
        }
        return grammarLessons.first
    }

    func relatedScenario(for word: WordItem) -> ScenarioDialogue? {
        let w = word.word.lowercased()
        for d in scenarioDialogues {
            if d.lines.contains(where: { $0.english.lowercased().contains(w) }) { return d }
        }
        switch word.category {
        case .travel: return scenarioDialogues.first { $0.id == "hotel-checkin" }
        case .work: return scenarioDialogues.first { $0.id == "work-standup" }
        case .social: return scenarioDialogues.first { $0.id == "greeting-intro" }
        default: return nil
        }
    }

    // MARK: - Dynamic Quiz Generator
    func generateDynamicQuiz(count: Int = 10) -> [QuizQuestion] {
        guard words.count >= 4 else { return Array(quizQuestions.shuffled().prefix(count)) }
        let pool = Array(words.shuffled().prefix(count))
        var result: [QuizQuestion] = []
        for (idx, item) in pool.enumerated() {
            let mod = idx % 3
            if mod == 0 {
                let distractors = words.filter { $0.id != item.id }.shuffled().prefix(3).map { $0.meaning }
                result.append(QuizQuestion(
                    id: "dyn-mc-\(item.word.lowercased())",
                    type: .multipleChoice, category: "词库·\(item.category.rawValue)",
                    prompt: "「\(item.word)」最准确的中文意思是？", audioText: item.word,
                    options: ([item.meaning] + distractors).shuffled(), correctAnswer: item.meaning,
                    explanation: "\(item.phoneticUS) · \(item.detailedExplanation.isEmpty ? item.usage : item.detailedExplanation)"
                ))
            } else if mod == 1 && !item.exampleSentence.isEmpty && item.exampleSentence.lowercased().contains(item.word.lowercased()) {
                let masked = item.exampleSentence.replacingOccurrences(of: item.word, with: "___", options: .caseInsensitive)
                let distractors = words.filter { $0.id != item.id }.shuffled().prefix(3).map { $0.word }
                result.append(QuizQuestion(
                    id: "dyn-fb-\(item.word.lowercased())",
                    type: .fillBlank, category: "词库填空·\(item.category.rawValue)",
                    prompt: "根据句意选择最合适的词/短语：\(masked)\n（\(item.exampleTranslation)）",
                    audioText: item.exampleSentence,
                    options: ([item.word] + distractors).shuffled(), correctAnswer: item.word,
                    explanation: "正确句子：\(item.exampleSentence)。\(item.usage)"
                ))
            } else {
                let isActuallyTrue = Bool.random()
                let shownMeaning = isActuallyTrue ? item.meaning : (words.first { $0.id != item.id && $0.meaning != item.meaning }?.meaning ?? "完全不知道")
                result.append(QuizQuestion(
                    id: "dyn-tf-\(item.word.lowercased())",
                    type: .trueFalse, category: "词库判断·\(item.category.rawValue)",
                    prompt: "判断对错：「\(item.word)」的意思是「\(shownMeaning)」吗？", audioText: item.word,
                    options: ["正确", "错误"], correctAnswer: isActuallyTrue ? "正确" : "错误",
                    explanation: "「\(item.word)」的正确意思是「\(item.meaning)」。\(item.spokenTip)"
                ))
            }
        }
        return result
    }

    // MARK: - Spaced Repetition & Tracking
    enum ReviewQuality { case forgot, fuzzy, remembered }

    func toggleBookmark(_ word: WordItem) {
        if let idx = words.firstIndex(where: { $0.id == word.id }) { words[idx].isBookmarked.toggle() }
    }

    func reviewWord(_ word: WordItem, quality: ReviewQuality) {
        guard let idx = words.firstIndex(where: { $0.id == word.id }) else { return }
        var item = words[idx]
        switch quality {
        case .forgot:
            item.repetitions = 0; item.intervalDays = 0; item.easeFactor = max(1.3, item.easeFactor - 0.2)
            item.nextReviewDate = Calendar.current.date(byAdding: .minute, value: 10, to: Date()) ?? Date()
        case .fuzzy:
            item.repetitions = max(1, item.repetitions); item.intervalDays = item.intervalDays <= 1 ? 1 : max(2, Int(Double(item.intervalDays) * 1.2))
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
        words[idx] = item; stats.totalReviews += 1; stats.recordStudyActivity()
    }

    func recordShadowingScore(for word: WordItem?, score: Int) {
        if let word = word, let idx = words.firstIndex(where: { $0.id == word.id }) { words[idx].lastScore = score }
        stats.recordStudyActivity(score: score)
        if score >= 80 { stats.addXP(15) } else if score >= 50 { stats.addXP(8) }
    }

    func markFoundationCompleted(_ id: String) {
        if !stats.completedFoundationIDs.contains(id) { stats.completedFoundationIDs.append(id); stats.addXP(25) }
    }
    func markGrammarCompleted(_ id: String) {
        if !stats.completedGrammarIDs.contains(id) { stats.completedGrammarIDs.append(id); stats.addXP(30) }
    }
    func markScenarioCompleted(_ id: String) {
        if !stats.completedScenarioIDs.contains(id) { stats.completedScenarioIDs.append(id); stats.addXP(25) }
    }

    func recordQuizAnswer(questionID: String, isCorrect: Bool) {
        stats.quizAnsweredCount += 1
        if isCorrect { stats.quizCorrectCount += 1; stats.addXP(10); wrongQuestionIDs.removeAll { $0 == questionID } }
        else { if !wrongQuestionIDs.contains(questionID) { wrongQuestionIDs.append(questionID) }; stats.recordStudyActivity() }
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
            words[i].intervalDays = 0; words[i].repetitions = 0; words[i].easeFactor = 2.5
            words[i].nextReviewDate = Date(); words[i].lastScore = nil
        }
    }

    func importWords(from url: URL) throws -> Int {
        let data = try Data(contentsOf: url)
        if url.pathExtension.lowercased() == "json" {
            let decoded = try JSONDecoder().decode([WordItem].self, from: data)
            return mergeWords(decoded)
        } else {
            guard let content = String(data: data, encoding: .utf8) else { return 0 }
            let lines = content.components(separatedBy: .newlines).filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
            let existing = Set(words.map { $0.word.lowercased() })
            var imported = 0
            for line in lines {
                let cols = line.components(separatedBy: ",").map { $0.trimmingCharacters(in: .whitespaces) }
                guard cols.count >= 3, cols[0].lowercased() != "word", !existing.contains(cols[0].lowercased()) else { continue }
                let ex = cols.count > 3 && !cols[3].isEmpty ? [UsageExample(english: cols[3], chinese: cols.count > 4 ? cols[4] : "", context: "导入例句")] : []
                words.insert(WordItem(word: cols[0], phoneticUS: cols.count > 1 ? cols[1] : "", meaning: cols[2], detailedExplanation: cols.count > 5 ? cols[5] : "", examples: ex, category: .custom), at: 0)
                imported += 1
            }
            return imported
        }
    }

    func exportJSON(to url: URL) throws {
        let encoder = JSONEncoder(); encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        try encoder.encode(words).write(to: url, options: .atomic)
    }

    private func loadAll() {
        if let d = try? Data(contentsOf: wordsURL), let x = try? JSONDecoder().decode([WordItem].self, from: d), !x.isEmpty { words = x } else { words = SampleWords.initial }
        if let d = try? Data(contentsOf: foundationURL), let x = try? JSONDecoder().decode([FoundationTopic].self, from: d), !x.isEmpty { foundationTopics = x } else { foundationTopics = FoundationData.topics }
        if let d = try? Data(contentsOf: grammarURL), let x = try? JSONDecoder().decode([GrammarLesson].self, from: d), !x.isEmpty { grammarLessons = x } else { grammarLessons = GrammarData.lessons }
        if let d = try? Data(contentsOf: scenariosURL), let x = try? JSONDecoder().decode([ScenarioDialogue].self, from: d), !x.isEmpty { scenarioDialogues = x } else { scenarioDialogues = ScenarioData.dialogues }
        if let d = try? Data(contentsOf: quizzesURL), let x = try? JSONDecoder().decode([QuizQuestion].self, from: d), !x.isEmpty { quizQuestions = x } else { quizQuestions = QuizData.allQuestions }
        if let d = try? Data(contentsOf: statsURL), let x = try? JSONDecoder().decode(LearningStats.self, from: d) { stats = x }
        if let d = try? Data(contentsOf: configURL), let x = try? JSONDecoder().decode(AIConfig.self, from: d) { aiConfig = x }
        if let d = try? Data(contentsOf: wrongURL), let x = try? JSONDecoder().decode([String].self, from: d) { wrongQuestionIDs = x }
    }

    private func saveWords() { guard !words.isEmpty, let d = try? JSONEncoder().encode(words) else { return }; try? d.write(to: wordsURL, options: .atomic) }
    private func saveFoundation() { guard !foundationTopics.isEmpty, let d = try? JSONEncoder().encode(foundationTopics) else { return }; try? d.write(to: foundationURL, options: .atomic) }
    private func saveGrammar() { guard !grammarLessons.isEmpty, let d = try? JSONEncoder().encode(grammarLessons) else { return }; try? d.write(to: grammarURL, options: .atomic) }
    private func saveScenarios() { guard !scenarioDialogues.isEmpty, let d = try? JSONEncoder().encode(scenarioDialogues) else { return }; try? d.write(to: scenariosURL, options: .atomic) }
    private func saveQuizzes() { guard !quizQuestions.isEmpty, let d = try? JSONEncoder().encode(quizQuestions) else { return }; try? d.write(to: quizzesURL, options: .atomic) }
    private func saveStats() { if let d = try? JSONEncoder().encode(stats) { try? d.write(to: statsURL, options: .atomic) } }
    private func saveConfig() { if let d = try? JSONEncoder().encode(aiConfig) { try? d.write(to: configURL, options: .atomic) } }
    private func saveWrongQuestions() { if let d = try? JSONEncoder().encode(wrongQuestionIDs) { try? d.write(to: wrongURL, options: .atomic) } }
}
