import SwiftUI

struct GamesHubView: View {
    enum GameType: String, CaseIterable, Identifiable {
        case match = "单词配对消消乐"
        case builder = "句子拼装大师"
        case listening = "听力闪电战"
        var id: String { rawValue }
    }

    @State private var activeGame: GameType = .match

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("趣味游戏乐园")
                        .font(.largeTitle.bold())
                    Text("寓教于乐，玩着把单词、语序和听力记住")
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Picker("选择游戏", selection: $activeGame) {
                    ForEach(GameType.allCases) { g in
                        Text(g.rawValue).tag(g)
                    }
                }
                .pickerStyle(.segmented)
                .frame(width: 390)
            }
            .padding(.horizontal, 24)
            .padding(.top, 18)

            switch activeGame {
            case .match: WordMatchGameView()
            case .builder: SentenceBuilderGameView()
            case .listening: ListeningBlitzGameView()
            }
        }
    }
}

// MARK: - Game 1: Word Match
private struct MatchCard: Identifiable {
    let id = UUID()
    let pairID: UUID
    let text: String
    let isEnglish: Bool
    var isMatched = false
}

private struct WordMatchGameView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var cards: [MatchCard] = []
    @State private var selectedCardID: UUID? = nil
    @State private var wrongFlashIDs: Set<UUID> = []
    @State private var score = 0
    @State private var combo = 0
    @State private var finished = false

    var body: some View {
        VStack(spacing: 18) {
            HStack {
                Label("得分：\(score)", systemImage: "star.fill").foregroundStyle(.orange).font(.headline)
                Label("连击：x\(max(1, combo))", systemImage: "bolt.fill").foregroundStyle(.blue).font(.headline)
                Label("最高：\(store.stats.bestMatchScore)", systemImage: "trophy.fill").foregroundStyle(.purple).font(.subheadline)
                Spacer()
                Button("新一局") { setupGame() }.sfGlassButton(prominent: false)
            }
            .padding(.horizontal, 28)

            if finished {
                VStack(spacing: 14) {
                    Text("🎉 全部配对成功！")
                        .font(.largeTitle.bold())
                    Text("本局得分 \(score) · 已为你发放 XP 奖励")
                        .foregroundStyle(.secondary)
                    Button("再玩一局") { setupGame() }
                        .sfGlassButton(prominent: true)
                        .controlSize(.large)
                }
                .padding(40)
                Spacer()
            } else {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                    ForEach(cards) { card in
                        Button {
                            tapCard(card)
                        } label: {
                            Text(card.text)
                                .font(.body.weight(.semibold))
                                .multilineTextAlignment(.center)
                                .padding(12)
                                .frame(maxWidth: .infinity, minHeight: 82)
                                .background(cardBg(card), in: RoundedRectangle(cornerRadius: 14))
                                .overlay(RoundedRectangle(cornerRadius: 14).stroke(cardBorder(card), lineWidth: 2))
                                .opacity(card.isMatched ? 0.25 : 1.0)
                        }
                        .buttonStyle(.plain)
                        .disabled(card.isMatched)
                    }
                }
                .padding(.horizontal, 28)
                Spacer()
            }
        }
        .onAppear { if cards.isEmpty { setupGame() } }
    }

    private func setupGame() {
        let pool = Array(store.words.shuffled().prefix(6))
        var list: [MatchCard] = []
        for w in pool {
            list.append(MatchCard(pairID: w.id, text: w.word, isEnglish: true))
            list.append(MatchCard(pairID: w.id, text: w.meaning, isEnglish: false))
        }
        cards = list.shuffled()
        selectedCardID = nil
        wrongFlashIDs = []
        score = 0
        combo = 0
        finished = false
    }

    private func tapCard(_ card: MatchCard) {
        if card.isEnglish {
            speech.speak(card.text, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
        }
        guard let firstID = selectedCardID else {
            selectedCardID = card.id
            return
        }
        if firstID == card.id {
            selectedCardID = nil
            return
        }
        guard let i1 = cards.firstIndex(where: { $0.id == firstID }),
              let i2 = cards.firstIndex(where: { $0.id == card.id }) else { return }

        if cards[i1].pairID == cards[i2].pairID && cards[i1].isEnglish != cards[i2].isEnglish {
            cards[i1].isMatched = true
            cards[i2].isMatched = true
            combo += 1
            score += 20 * combo
            selectedCardID = nil
            if cards.allSatisfy({ $0.isMatched }) {
                finished = true
                store.recordGameScore(game: "match", score: score)
            }
        } else {
            combo = 0
            wrongFlashIDs = [firstID, card.id]
            selectedCardID = nil
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) {
                wrongFlashIDs.removeAll()
            }
        }
    }

    private func cardBg(_ card: MatchCard) -> Color {
        if card.isMatched { return Color.green.opacity(0.15) }
        if wrongFlashIDs.contains(card.id) { return Color.red.opacity(0.22) }
        if selectedCardID == card.id { return Color.accentColor.opacity(0.22) }
        return Color.secondary.opacity(0.08)
    }

    private func cardBorder(_ card: MatchCard) -> Color {
        if wrongFlashIDs.contains(card.id) { return .red }
        if selectedCardID == card.id { return .accentColor }
        return Color.clear
    }
}

// MARK: - Game 2: Sentence Builder
private struct SentenceBuilderGameView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var index = 0
    @State private var pool: [String] = []
    @State private var chosen: [String] = []
    @State private var score = 0
    @State private var feedback: String? = nil
    @State private var isCorrect = false

    private var puzzle: SentencePuzzle {
        QuizData.sentencePuzzles[index % QuizData.sentencePuzzles.count]
    }

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Label("得分：\(score)", systemImage: "star.fill").foregroundStyle(.orange).font(.headline)
                Label("最高：\(store.stats.bestBuilderScore)", systemImage: "trophy.fill").foregroundStyle(.purple).font(.subheadline)
                Spacer()
                Text("第 \((index % QuizData.sentencePuzzles.count) + 1) / \(QuizData.sentencePuzzles.count) 关")
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 28)

            VStack(spacing: 16) {
                Text(puzzle.chinese)
                    .font(.title2.bold())
                Text("提示：\(puzzle.tip)")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                // Answer area
                HStack(spacing: 8) {
                    if chosen.isEmpty {
                        Text("点击下方词块拼出正确英文句子…")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(Array(chosen.enumerated()), id: \.offset) { idx, w in
                            Button(w) {
                                chosen.remove(at: idx)
                                pool.append(w)
                                feedback = nil
                            }
                            .sfGlassButton(prominent: true)
                        }
                    }
                }
                .padding(16)
                .frame(maxWidth: .infinity, minHeight: 68)
                .background(Color.secondary.opacity(0.08), in: RoundedRectangle(cornerRadius: 14))

                // Word bank area
                FlowChipsLayout(spacing: 8) {
                    ForEach(Array(pool.enumerated()), id: \.offset) { idx, w in
                        Button(w) {
                            pool.remove(at: idx)
                            chosen.append(w)
                            feedback = nil
                        }
                        .sfGlassButton(prominent: false)
                        .controlSize(.large)
                    }
                }

                if let fb = feedback {
                    Text(fb)
                        .font(.headline)
                        .foregroundStyle(isCorrect ? .green : .red)
                }

                HStack(spacing: 12) {
                    Button("重排本关") { loadPuzzle() }.sfGlassButton(prominent: false)
                    Button("检查语序") { checkAnswer() }
                        .sfGlassButton(prominent: true)
                        .disabled(!pool.isEmpty)
                    if isCorrect {
                        Button("下一关") {
                            index += 1
                            loadPuzzle()
                        }
                        .sfGlassButton(prominent: true)
                        .tint(.green)
                    }
                }
            }
            .padding(28)
            .frame(maxWidth: 740)
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))
            .padding(.horizontal, 28)

            Spacer()
        }
        .onAppear { if pool.isEmpty && chosen.isEmpty { loadPuzzle() } }
    }

    private func loadPuzzle() {
        pool = puzzle.words.shuffled()
        chosen = []
        feedback = nil
        isCorrect = false
    }

    private func checkAnswer() {
        let userSentence = chosen.joined(separator: " ")
        let targetSentence = puzzle.words.joined(separator: " ")
        if userSentence == targetSentence {
            isCorrect = true
            score += 30
            feedback = "🎉 完全正确！+30 分"
            speech.speak(targetSentence, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
            store.recordGameScore(game: "builder", score: score)
        } else {
            isCorrect = false
            feedback = "语序还不对哦，再点词块调整一下！"
        }
    }
}

// MARK: - Game 3: Listening Blitz
private struct ListeningBlitzGameView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var targetWord: WordItem? = nil
    @State private var choices: [WordItem] = []
    @State private var score = 0
    @State private var streak = 0
    @State private var feedback: String? = nil
    @State private var answered = false

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Label("得分：\(score)", systemImage: "star.fill").foregroundStyle(.orange).font(.headline)
                Label("连对：\(streak)", systemImage: "flame.fill").foregroundStyle(.red).font(.headline)
                Label("最高：\(store.stats.bestListeningScore)", systemImage: "trophy.fill").foregroundStyle(.purple).font(.subheadline)
                Spacer()
            }
            .padding(.horizontal, 28)

            VStack(spacing: 20) {
                Button {
                    if let t = targetWord {
                        speech.speak(t.word, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                    }
                } label: {
                    Label("再听一遍发音", systemImage: "speaker.wave.3.fill")
                        .font(.title3.bold())
                        .padding(.horizontal, 18)
                        .padding(.vertical, 8)
                }
                .sfGlassButton(prominent: true)
                .controlSize(.large)

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 14) {
                    ForEach(choices) { item in
                        Button {
                            pick(item)
                        } label: {
                            VStack(spacing: 4) {
                                Text(item.meaning)
                                    .font(.headline)
                                if answered {
                                    Text(item.word)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .frame(maxWidth: .infinity, minHeight: 74)
                            .background(choiceBg(item), in: RoundedRectangle(cornerRadius: 14))
                        }
                        .buttonStyle(.plain)
                        .disabled(answered)
                    }
                }

                if let fb = feedback {
                    Text(fb).font(.headline)
                    Button("下一题") { nextRound() }
                        .sfGlassButton(prominent: true)
                }
            }
            .padding(28)
            .frame(maxWidth: 640)
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))
            .padding(.horizontal, 28)

            Spacer()
        }
        .onAppear { if targetWord == nil { nextRound() } }
    }

    private func nextRound() {
        let pool = store.words.shuffled()
        guard let target = pool.first else { return }
        targetWord = target
        var opts = Array(pool.prefix(4))
        if !opts.contains(where: { $0.id == target.id }) { opts[0] = target }
        choices = opts.shuffled()
        answered = false
        feedback = nil
        speech.speak(target.word, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
    }

    private func pick(_ item: WordItem) {
        guard let target = targetWord else { return }
        answered = true
        if item.id == target.id {
            streak += 1
            score += 15 * min(5, streak)
            feedback = "听得真准！\(target.word) = \(target.meaning)"
            store.recordGameScore(game: "listening", score: score)
        } else {
            streak = 0
            feedback = "正确答案是：\(target.word)（\(target.meaning)）"
        }
    }

    private func choiceBg(_ item: WordItem) -> Color {
        guard answered, let target = targetWord else { return Color.secondary.opacity(0.09) }
        return item.id == target.id ? Color.green.opacity(0.22) : Color.secondary.opacity(0.05)
    }
}

struct FlowChipsLayout: Layout {
    var spacing: CGFloat = 8
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        var x: CGFloat = 0, y: CGFloat = 0, rowH: CGFloat = 0
        for s in subviews {
            let sz = s.sizeThatFits(.unspecified)
            if x + sz.width > maxWidth && x > 0 { x = 0; y += rowH + spacing; rowH = 0 }
            x += sz.width + spacing; rowH = max(rowH, sz.height)
        }
        return CGSize(width: maxWidth, height: y + rowH)
    }
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX, y = bounds.minY, rowH: CGFloat = 0
        for s in subviews {
            let sz = s.sizeThatFits(.unspecified)
            if x + sz.width > bounds.maxX && x > bounds.minX { x = bounds.minX; y += rowH + spacing; rowH = 0 }
            s.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(sz))
            x += sz.width + spacing; rowH = max(rowH, sz.height)
        }
    }
}
