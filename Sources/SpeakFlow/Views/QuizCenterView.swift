import SwiftUI

struct QuizCenterView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    enum QuizMode: String, CaseIterable, Identifiable {
        case wordBankDynamic = "词库动态刷题"
        case mixed = "固定精选测验"
        case choice = "选择题"
        case fill = "填空题"
        case judge = "判断题"
        case wrong = "错题本重练"
        var id: String { rawValue }
    }

    @State private var mode: QuizMode = .wordBankDynamic
    @State private var sessionQuestions: [QuizQuestion] = []
    @State private var currentIndex = 0
    @State private var selectedOption: String? = nil
    @State private var sessionCorrect = 0
    @State private var isFinished = false

    private var currentQuestion: QuizQuestion? {
        guard currentIndex >= 0 && currentIndex < sessionQuestions.count else { return nil }
        return sessionQuestions[currentIndex]
    }

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("综合练习中心").font(.largeTitle.bold())
                    Text(mode == .wordBankDynamic
                         ? "实时从你的 \(store.words.count) 个词库中随机生成选择、填空与判断题"
                         : "固定题库共 \(QuizData.allQuestions.count) 题 · 点击英文即可朗读")
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Picker("模式", selection: $mode) {
                    ForEach(QuizMode.allCases) { m in Text(m.rawValue).tag(m) }
                }
                .frame(width: 180)
                .onChange(of: mode) { startSession() }
                Button("换一批新题") { startSession() }.sfGlassButton(prominent: false)
            }
            .padding(.horizontal, 28).padding(.top, 20)

            if isFinished {
                let total = max(1, sessionQuestions.count)
                let percent = Int(round(Double(sessionCorrect) / Double(total) * 100))
                let grade = percent >= 90 ? "A+" : (percent >= 80 ? "A" : (percent >= 60 ? "B" : "加油"))
                VStack(spacing: 16) {
                    Image(systemName: percent >= 80 ? "trophy.fill" : "medal.fill").font(.system(size: 56)).foregroundStyle(percent >= 80 ? Color.yellow : Color.blue)
                    Text("本次成绩：\(percent) 分（\(grade)）").font(.largeTitle.bold())
                    Text("答对 \(sessionCorrect) / \(sessionQuestions.count) 题 · 已自动发放 XP").foregroundStyle(.secondary)
                    Button("再来一组") { startSession() }.sfGlassButton(prominent: true).controlSize(.large)
                }
                .padding(40).frame(maxWidth: 560).sfHoverCard(cornerRadius: 20, tint: .green)
                Spacer()
            } else if let q = currentQuestion {
                ProgressView(value: Double(currentIndex), total: Double(max(1, sessionQuestions.count))).padding(.horizontal, 28)
                VStack(alignment: .leading, spacing: 18) {
                    HStack {
                        Text(q.type.rawValue).font(.caption.bold()).padding(.horizontal, 10).padding(.vertical, 4)
                            .background(Color.accentColor.opacity(0.15), in: Capsule()).foregroundStyle(Color.accentColor)
                        Text(q.category).font(.caption).foregroundStyle(.secondary)
                        Spacer()
                        Text("第 \(currentIndex + 1) / \(sessionQuestions.count) 题").font(.caption.monospacedDigit()).foregroundStyle(.secondary)
                    }
                    Text(q.prompt).font(.title2.bold())
                    if let audio = q.audioText {
                        Button { speech.speak(audio, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate) } label: {
                            Label("朗读提示发音", systemImage: "speaker.wave.2.fill")
                        }.sfGlassButton(prominent: false).controlSize(.small)
                    }
                    VStack(spacing: 10) {
                        ForEach(q.options, id: \.self) { opt in
                            Button { answer(opt, for: q) } label: {
                                HStack {
                                    Text(opt).font(.body.weight(.medium))
                                    Spacer()
                                    if let chosen = selectedOption {
                                        if opt == q.correctAnswer { Image(systemName: "checkmark.circle.fill").foregroundStyle(Color.green) }
                                        else if opt == chosen { Image(systemName: "xmark.circle.fill").foregroundStyle(Color.red) }
                                    }
                                }
                                .padding(14)
                                .background(optionBackground(opt, q: q), in: RoundedRectangle(cornerRadius: 12))
                                .overlay(RoundedRectangle(cornerRadius: 12).stroke(optionBorder(opt, q: q), lineWidth: 1.5))
                            }
                            .buttonStyle(.plain)
                            .disabled(selectedOption != nil)
                        }
                    }
                    if let chosen = selectedOption {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(chosen == q.correctAnswer ? "回答正确！+10 XP" : "答错了，正确答案：\(q.correctAnswer)")
                                .font(.headline).foregroundStyle(chosen == q.correctAnswer ? Color.green : Color.red)
                            Text(q.explanation).font(.callout).foregroundStyle(.secondary)
                        }
                        .padding(14).frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.secondary.opacity(0.08), in: RoundedRectangle(cornerRadius: 12))
                        HStack {
                            Spacer()
                            Button(currentIndex + 1 < sessionQuestions.count ? "下一题" : "查看成绩") { nextQuestion() }
                                .sfGlassButton(prominent: true).controlSize(.large)
                        }
                    }
                }
                .padding(28).frame(maxWidth: 720).sfHoverCard(cornerRadius: 20, tint: .accentColor).padding(.horizontal, 28)
                Spacer()
            } else {
                VStack(spacing: 12) {
                    Image(systemName: "checkmark.seal.fill").font(.system(size: 48)).foregroundStyle(Color.green)
                    Text(mode == .wrong ? "太棒了！错题本目前是空的。" : "暂无题目").font(.title3.bold())
                }.padding(.top, 80)
                Spacer()
            }
        }
        .onAppear { if sessionQuestions.isEmpty { startSession() } }
    }

    private func startSession() {
        switch mode {
        case .wordBankDynamic:
            sessionQuestions = store.generateDynamicQuiz(count: 10)
        case .mixed:
            sessionQuestions = Array(QuizData.allQuestions.shuffled().prefix(10))
        case .choice:
            sessionQuestions = Array(QuizData.allQuestions.filter { $0.type == .multipleChoice }.shuffled().prefix(10))
        case .fill:
            sessionQuestions = Array(QuizData.allQuestions.filter { $0.type == .fillBlank }.shuffled().prefix(10))
        case .judge:
            sessionQuestions = Array(QuizData.allQuestions.filter { $0.type == .trueFalse }.shuffled().prefix(10))
        case .wrong:
            let staticWrong = QuizData.allQuestions.filter { store.wrongQuestionIDs.contains($0.id) }
            sessionQuestions = staticWrong
        }
        currentIndex = 0; selectedOption = nil; sessionCorrect = 0; isFinished = false
    }

    private func answer(_ option: String, for q: QuizQuestion) {
        selectedOption = option
        let correct = (option == q.correctAnswer)
        if correct { sessionCorrect += 1 }
        if let audio = q.audioText { speech.speak(audio, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate) }
        store.recordQuizAnswer(questionID: q.id, isCorrect: correct)
    }

    private func nextQuestion() {
        if currentIndex + 1 < sessionQuestions.count { currentIndex += 1; selectedOption = nil }
        else { isFinished = true }
    }

    private func optionBackground(_ opt: String, q: QuizQuestion) -> Color {
        guard let chosen = selectedOption else { return Color.secondary.opacity(0.06) }
        if opt == q.correctAnswer { return Color.green.opacity(0.16) }
        if opt == chosen { return Color.red.opacity(0.16) }
        return Color.secondary.opacity(0.04)
    }

    private func optionBorder(_ opt: String, q: QuizQuestion) -> Color {
        guard let chosen = selectedOption else { return Color.primary.opacity(0.08) }
        if opt == q.correctAnswer { return .green }
        if opt == chosen { return .red }
        return Color.clear
    }
}
