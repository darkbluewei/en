import SwiftUI

struct StudyView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var showMeaning = false
    @State private var currentWordId: UUID? = nil

    private var activeWord: WordItem? {
        let queue = store.dueWords
        if let id = currentWordId, let match = queue.first(where: { $0.id == id }) {
            return match
        }
        return queue.first
    }

    var body: some View {
        VStack(spacing: 24) {
            // Header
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
                    .buttonStyle(.bordered)
                }
            }
            .padding(.horizontal, 28)
            .padding(.top, 20)

            Spacer()

            if let word = activeWord {
                // Flashcard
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
                        .multilineTextAlignment(.center)

                    Text(word.phonetic)
                        .font(.title3)
                        .foregroundStyle(.secondary)

                    HStack(spacing: 12) {
                        Button {
                            speech.speak(word.word, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                        } label: {
                            Label("朗读单词", systemImage: "speaker.wave.2.fill")
                        }
                        .buttonStyle(.bordered)

                        Button {
                            speech.speak(word.exampleSentence, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                        } label: {
                            Label("朗读例句", systemImage: "text.bubble.fill")
                        }
                        .buttonStyle(.bordered)
                    }

                    Divider()
                        .padding(.vertical, 4)

                    if showMeaning {
                        VStack(spacing: 12) {
                            Text(word.meaning)
                                .font(.title2.weight(.semibold))

                            VStack(spacing: 4) {
                                Text(word.exampleSentence)
                                    .font(.body)
                                    .multilineTextAlignment(.center)
                                Text(word.exampleTranslation)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center)
                            }

                            if !word.spokenTip.isEmpty {
                                HStack(alignment: .top, spacing: 6) {
                                    Image(systemName: "lightbulb.fill")
                                        .foregroundStyle(.yellow)
                                    Text(word.spokenTip)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                .padding(10)
                                .background(Color.secondary.opacity(0.08), in: RoundedRectangle(cornerRadius: 10))
                            }
                        }
                        .transition(.opacity.combined(with: .move(edge: .bottom)))
                    } else {
                        Button("点击显示释义与例句") {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                showMeaning = true
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                        .padding(.vertical, 12)
                    }
                }
                .padding(32)
                .frame(maxWidth: 640)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.primary.opacity(0.08), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.06), radius: 16, y: 8)
                .padding(.horizontal, 28)

                // Review buttons
                if showMeaning {
                    HStack(spacing: 16) {
                        Button {
                            rate(word, .forgot)
                        } label: {
                            VStack(spacing: 2) {
                                Text("忘了")
                                    .font(.headline)
                                Text("10 分钟后")
                                    .font(.caption2)
                                    .foregroundStyle(.secondary)
                            }
                            .frame(width: 130, height: 48)
                        }
                        .buttonStyle(.bordered)
                        .tint(.red)

                        Button {
                            rate(word, .fuzzy)
                        } label: {
                            VStack(spacing: 2) {
                                Text("模糊")
                                    .font(.headline)
                                Text("1–2 天后")
                                    .font(.caption2)
                                    .foregroundStyle(.secondary)
                            }
                            .frame(width: 130, height: 48)
                        }
                        .buttonStyle(.bordered)
                        .tint(.orange)

                        Button {
                            rate(word, .remembered)
                        } label: {
                            VStack(spacing: 2) {
                                Text("记住了")
                                    .font(.headline)
                                Text("拉长间隔")
                                    .font(.caption2)
                                    .foregroundStyle(.white.opacity(0.8))
                            }
                            .frame(width: 130, height: 48)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.green)
                    }
                    .padding(.top, 4)
                }
            } else {
                VStack(spacing: 14) {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 56))
                        .foregroundStyle(.green)
                    Text("今日复习已全部完成！")
                        .font(.title2.bold())
                    Text("你可以去「口语跟读」练发音，或找「AI 私教」用新词对话。")
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func rate(_ word: WordItem, _ quality: DataStore.ReviewQuality) {
        withAnimation(.easeInOut(duration: 0.2)) {
            showMeaning = false
            store.reviewWord(word, quality: quality)
            currentWordId = store.dueWords.first?.id
        }
    }
}
