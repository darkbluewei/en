import SwiftUI

struct QuizCenterView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    enum QuizMode: String, CaseIterable, Identifiable {
        case mixed = "综合测验"
        case choice = "选择题"
        case fill = "填空题"
        case judge = "判断题"
        case wrong = "错题本重练"
        var id: String { rawValue }
    }

    @State private var mode: QuizMode = .mixed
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
                    Text("综合练习中心")
                        .font(.largeTitle.bold())
                    Text("选择题、填空题、判断题自动判分，错题自动收入错题本")
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Picker("题型", selection: $mode) {
                    ForEach(QuizMode.allCases) { m in
                        Text(m.rawValue).tag(m)
                    }
                }
                .frame(width: 170)
                .onChange(of: mode) { startSession() }

                Button("重新出题") { startSession() }
                    .sfGlassButton(prominent: false)
            }
            .padding(.horizontal, 28)
            .padding(.top, 20)

            if isFinished {
                let total = max(1, sessionQuestions.count)
                let percent = Int(round(Double(sessionCorrect) / Double(total) * 100))
                let grade = percent >= 90 ? "A+" : (percent >= 80 ? "A" : (percent >= 60 ? "B" : "加油"))

                VStack(spacing: 16) {
                    Image(systemName: percent >= 80 ? "trophy.fill" : "medal.fill")
                        .font(.system(size: 56))
                        .foregroundStyle(percent >= 80 ? .yellow : .blue)
                    Text("本次成绩：\(percent) 分（\(grade)）")
                        .font(.largeTitle.bold())
                    Text("答对 \(sessionCorrect) / \(sessionQuestions.count) 题 · 已自动获得经验奖励")
                        .foregroundStyle(.secondary)
                    Button("再来一组") { startSession() }
                        .sfGlassButton(prominent: true)
                        .controlSize(.large)
                }
                .padding(40)
                .frame(maxWidth: 560)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))
                Spacer()
            } else if let q = currentQuestion {
                ProgressView(value: Double(currentIndex), total: Double(max(1, sessionQuestions.count)))
                    .padding(.horizontal, 28)

                VStack(alignment: .leading, spacing: 18) {
                    HStack {
                        Text(q.type.rawValue)
                            .font(.caption.bold())
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(Color.accentColor.opacity(0.15), in: Capsule())
                            .foregroundStyle(Color.accentColor)
                        Text(q.category)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text("第 \(currentIndex + 1) / \(sessionQuestions.count) 题")
                            .font(.caption.monospacedDigit())
                            .foregroundStyle(.secondary)
                    }

                    Text(q.prompt)
                        .font(.title2.bold())

                    if let audio = q.audioText, selectedOption != nil {
                        Button {
                            speech.speak(audio, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                        } label: {
                            Label("朗读正确句子", systemImage: "speaker.wave.2.fill")
                        }
                        .sfGlassButton(prominent: false)
                        .controlSize(.small)
                    }

                    VStack(spacing: 10) {
                        ForEach(q.options, id: \.self) { opt in
                            Button {
                                answer(opt, for: q)
                            } label: {
                                HStack {
                                    Text(opt)
                                        .font(.body.weight(.medium))
                                    Spacer()
                                    if let chosen = selectedOption {
                                        if opt == q.correctAnswer {
                                            Image(systemName: "checkmark.circle.fill").foregroundStyle(.green)
                                        } else if opt == chosen {
                                            Image(systemName: "xmark.circle.fill").foregroundStyle(.red)
                                        }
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
                                .font(.headline)
                                .foregroundStyle(chosen == q.correctAnswer ? .green : .red)
                            Text(q.explanation)
                                .font(.callout)
                                .foregroundStyle(.secondary)
                        }
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.secondary.opacity(0.08), in: RoundedRectangle(cornerRadius: 12))

                        HStack {
                            Spacer()
                            Button(currentIndex + 1 < sessionQuestions.count ? "下一题" : "查看成绩") {
                                nextQuestion()
                            }
                            .sfGlassButton(prominent: true)
                            .controlSize(.large)
                        }
                    }
                }
                .padding(28)
                .frame(maxWidth: 720)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))
                .padding(.horizontal, 28)

                Spacer()
            } else {
                VStack(spacing: 12) {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(.green)
                    Text(mode == .wrong ? "太棒了！错题本目前是空的。" : "暂无题目")
                        .font(.title3.bold())
                }
                .padding(.top, 80)
                Spacer()
            }
        }
        .onAppear {
            if sessionQuestions.isEmpty { startSession() }
        }
    }

    private func startSession() {
        let base: [QuizQuestion]
        switch mode {
        case .mixed: base = QuizData.allQuestions.shuffled()
        case .choice: base = QuizData.allQuestions.filter { $0.type == .multipleChoice }.shuffled()
        case .fill: base = QuizData.allQuestions.filter { $0.type == .fillBlank }.shuffled()
        case .judge: base = QuizData.allQuestions.filter { $0.type == .trueFalse }.shuffled()
        case .wrong: base = QuizData.allQuestions.filter { store.wrongQuestionIDs.contains($0.id) }
        }
        sessionQuestions = Array(base.prefix(10))
        currentIndex = 0
        selectedOption = nil
        sessionCorrect = 0
        isFinished = false
    }

    private func answer(_ option: String, for q: QuizQuestion) {
        selectedOption = option
        let correct = (option == q.correctAnswer)
        if correct { sessionCorrect += 1 }
        store.recordQuizAnswer(questionID: q.id, isCorrect: correct)
    }

    private func nextQuestion() {
        if currentIndex + 1 < sessionQuestions.count {
            currentIndex += 1
            selectedOption = nil
        } else {
            isFinished = true
        }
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
