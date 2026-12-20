import SwiftUI

struct StudyView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var showMeaning = false
    @State private var currentWordId: UUID? = nil
    @State private var detailWord: WordItem? = nil

    private var activeWord: WordItem? {
        let queue = store.dueWords
        if let id = currentWordId, let match = queue.first(where: { $0.id == id }) { return match }
        return queue.first
    }

    var body: some View {
        VStack(spacing: 22) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("今日背词").font(.largeTitle.bold())
                    Text("待复习 \(store.dueWords.count) 词 · 已掌握 \(store.masteredCount) / \(store.words.count) 词").foregroundStyle(.secondary)
                }
                Spacer()
                if store.dueWords.isEmpty {
                    Button("重置复习进度") { store.resetProgress(); showMeaning = false }.sfGlassButton(prominent: false)
                }
            }
            .padding(.horizontal, 28).padding(.top, 20)

            Spacer()

            if let word = activeWord {
                VStack(spacing: 18) {
                    HStack {
                        Text(word.category.rawValue).font(.caption.weight(.medium)).padding(.horizontal, 10).padding(.vertical, 4)
                            .background(Color.accentColor.opacity(0.12), in: Capsule()).foregroundStyle(Color.accentColor)
                        Text(word.partOfSpeech).font(.caption).foregroundStyle(.secondary)
                        Spacer()
                        Button { detailWord = word } label: { Label("完整详解", systemImage: "book.pages") }
                            .font(.caption.weight(.semibold)).buttonStyle(.plain).foregroundStyle(Color.accentColor)
                    }
                    SpeakableText(text: word.word, font: .system(size: 40, weight: .bold, design: .rounded))
                    Text(word.phoneticUS).font(.title3).foregroundStyle(.secondary)
                    HStack(spacing: 12) {
                        Button { speech.speak(word.word, accent: "en-US", rate: store.aiConfig.speechRate) } label: { Label("美音", systemImage: "speaker.wave.2.fill") }.sfGlassButton(prominent: false)
                        Button { speech.speak(word.word, accent: "en-GB", rate: store.aiConfig.speechRate) } label: { Label("英音", systemImage: "speaker.wave.2") }.sfGlassButton(prominent: false)
                        Button { speech.speakSlowly(word.word, accent: store.aiConfig.preferredAccent) } label: { Label("慢读", systemImage: "tortoise") }.sfGlassButton(prominent: false)
                    }
                    Divider()
                    if showMeaning {
                        VStack(spacing: 10) {
                            Text(word.meaning).font(.title2.weight(.semibold))
                            if let ex = word.examples.first {
                                SpeakableText(text: ex.english, font: .body.weight(.medium))
                                Text(ex.chinese).font(.subheadline).foregroundStyle(.secondary)
                            }
                            if !word.synonyms.isEmpty {
                                FlowChipsLayout(spacing: 6) {
                                    Text("近义：").font(.caption).foregroundStyle(.secondary)
                                    ForEach(word.synonyms) { s in SpeakableChip(text: s.english, tint: .orange) }
                                }
                            }
                        }
                    } else {
                        Button("点击显示释义、用法与例句") { withAnimation { showMeaning = true } }
                            .sfGlassButton(prominent: true).controlSize(.large)
                    }
                }
                .padding(32).frame(maxWidth: 680).sfHoverCard(cornerRadius: 20, tint: .accentColor)

                if showMeaning {
                    HStack(spacing: 16) {
                        Button("忘了 (10分钟)") { rate(word, .forgot) }.sfGlassButton(prominent: false).tint(.red).controlSize(.large)
                        Button("模糊 (+5 XP)") { rate(word, .fuzzy) }.sfGlassButton(prominent: false).tint(.orange).controlSize(.large)
                        Button("记住了 (+10 XP)") { rate(word, .remembered) }.sfGlassButton(prominent: true).tint(.green).controlSize(.large)
                    }
                }
            } else {
                VStack(spacing: 12) {
                    Image(systemName: "checkmark.seal.fill").font(.system(size: 56)).foregroundStyle(Color.green)
                    Text("今日背词已完成！去玩局「游戏乐园」巩固吧。").font(.title2.bold())
                }
            }
            Spacer()
        }
        .sheet(item: $detailWord) { w in
            VStack(spacing: 0) {
                HStack { Text("词条详解").font(.headline); Spacer(); Button("关闭") { detailWord = nil }.sfGlassButton(prominent: false) }.padding()
                Divider()
                WordDetailView(word: w)
            }
            .frame(minWidth: 680, minHeight: 580)
        }
    }

    private func rate(_ word: WordItem, _ quality: DataStore.ReviewQuality) {
        withAnimation { showMeaning = false; store.reviewWord(word, quality: quality); currentWordId = store.dueWords.first?.id }
    }
}
