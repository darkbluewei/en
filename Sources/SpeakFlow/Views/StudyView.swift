import SwiftUI

struct StudyView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var showMeaning = false
    @State private var currentWordId: UUID? = nil

    private var activeWord: WordItem? {
        let queue = store.dueWords
        if let id = currentWordId, let match = queue.first(where: { $0.id == id }) { return match }
        return queue.first
    }

    var body: some View {
        VStack(spacing: 24) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("今日背词")
                        .font(.largeTitle.bold())
                    Text("待复习 \(store.dueWords.count) 词 · 已掌握 \(store.masteredCount) / \(store.words.count) 词")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                if store.dueWords.isEmpty {
                    Button("重置复习进度") {
                        store.resetProgress()
                        showMeaning = false
                    }
                    .sfGlassButton(prominent: false)
                }
            }
            .padding(.horizontal, 28)
            .padding(.top, 20)

            Spacer()

            if let word = activeWord {
                VStack(spacing: 20) {
                    HStack {
                        Text(word.category.rawValue)
                            .font(.caption.weight(.medium))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(Color.accentColor.opacity(0.12), in: Capsule())
                            .foregroundStyle(Color.accentColor)
                        Spacer()
                        if let last = word.lastScore {
                            Label("跟读 \(last)%", systemImage: "waveform")
                                .font(.caption)
                                .foregroundStyle(last >= 80 ? .green : .orange)
                        }
                    }
                    Text(word.word)
                        .font(.system(size: 40, weight: .bold, design: .rounded))
                    Text(word.phonetic)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                    HStack(spacing: 12) {
                        Button {
                            speech.speak(word.word, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                        } label: { Label("朗读单词", systemImage: "speaker.wave.2.fill") }.sfGlassButton(prominent: false)
                        Button {
                            speech.speak(word.exampleSentence, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                        } label: { Label("朗读例句", systemImage: "text.bubble.fill") }.sfGlassButton(prominent: false)
                    }
                    Divider()
                    if showMeaning {
                        VStack(spacing: 10) {
                            Text(word.meaning).font(.title2.weight(.semibold))
                            Text(word.exampleSentence).font(.body)
                            Text(word.exampleTranslation).font(.subheadline).foregroundStyle(.secondary)
                            if !word.spokenTip.isEmpty {
                                Text("发音提示：\(word.spokenTip)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .padding(8)
                                    .background(Color.secondary.opacity(0.08), in: RoundedRectangle(cornerRadius: 8))
                            }
                        }
                    } else {
                        Button("点击显示释义与例句") {
                            withAnimation { showMeaning = true }
                        }
                        .sfGlassButton(prominent: true)
                        .controlSize(.large)
                    }
                }
                .padding(32)
                .frame(maxWidth: 640)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))

                if showMeaning {
                    HStack(spacing: 16) {
                        Button("忘了 (10分钟)") { rate(word, .forgot) }.sfGlassButton(prominent: false).tint(.red).controlSize(.large)
                        Button("模糊 (+5 XP)") { rate(word, .fuzzy) }.sfGlassButton(prominent: false).tint(.orange).controlSize(.large)
                        Button("记住了 (+10 XP)") { rate(word, .remembered) }.sfGlassButton(prominent: true).tint(.green).controlSize(.large)
                    }
                }
            } else {
                VStack(spacing: 12) {
                    Image(systemName: "checkmark.seal.fill").font(.system(size: 56)).foregroundStyle(.green)
                    Text("今日背词已完成！去玩局「游戏乐园」巩固一下吧。")
                        .font(.title2.bold())
                }
            }
            Spacer()
        }
    }

    private func rate(_ word: WordItem, _ quality: DataStore.ReviewQuality) {
        withAnimation {
            showMeaning = false
            store.reviewWord(word, quality: quality)
            currentWordId = store.dueWords.first?.id
        }
    }
}
