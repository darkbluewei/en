import SwiftUI

struct ShadowingView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var selectedWordId: UUID? = nil
    @State private var practiceSentenceMode = true

    private var selectedWord: WordItem? {
        if let id = selectedWordId, let match = store.words.first(where: { $0.id == id }) { return match }
        return store.words.first
    }

    private var targetText: String {
        guard let w = selectedWord else { return "" }
        return practiceSentenceMode && !w.exampleSentence.isEmpty ? w.exampleSentence : w.word
    }

    var body: some View {
        HStack(spacing: 0) {
            List(store.words, selection: $selectedWordId) { item in
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(item.word).font(.headline)
                        Text(item.meaning).font(.caption).foregroundStyle(.secondary).lineLimit(1)
                    }
                    Spacer()
                    if let s = item.lastScore {
                        Text("\(s)%").font(.caption2.weight(.semibold)).foregroundStyle(s >= 80 ? .green : .orange)
                    }
                }
                .padding(.vertical, 3)
            }
            .frame(width: 240)

            Divider()

            VStack(spacing: 20) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("口语跟读打分").font(.largeTitle.bold())
                        Text("听示范 → 录音跟读 → 逐词高亮对比打分").font(.subheadline).foregroundStyle(.secondary)
                    }
                    Spacer()
                    Picker("模式", selection: $practiceSentenceMode) {
                        Text("练单词").tag(false)
                        Text("练例句").tag(true)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 170)
                }

                if let word = selectedWord {
                    VStack(spacing: 12) {
                        Text(targetText)
                            .font(.system(size: practiceSentenceMode ? 24 : 36, weight: .bold, design: .rounded))
                            .multilineTextAlignment(.center)
                        Text(practiceSentenceMode ? word.exampleTranslation : "\(word.phonetic) · \(word.meaning)")
                            .foregroundStyle(.secondary)
                    }
                    .padding(28)
                    .frame(maxWidth: .infinity)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 18))

                    HStack(spacing: 16) {
                        Button {
                            speech.speak(targetText, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                        } label: { Label("听示范", systemImage: "speaker.wave.2.fill").frame(minWidth: 110) }
                        .buttonStyle(.bordered).controlSize(.large)

                        Button {
                            if speech.isRecording {
                                speech.stopRecording(targetText: targetText)
                                if let score = speech.lastScore {
                                    store.recordShadowingScore(for: word, score: score)
                                }
                            } else {
                                speech.startRecording(accent: store.aiConfig.preferredAccent)
                            }
                        } label: {
                            Label(speech.isRecording ? "停止并评分" : "开始跟读",
                                  systemImage: speech.isRecording ? "stop.circle.fill" : "mic.fill")
                                .frame(minWidth: 140)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(speech.isRecording ? .red : .accentColor)
                        .controlSize(.large)
                    }

                    if !speech.statusMessage.isEmpty {
                        Text(speech.statusMessage).foregroundStyle(.secondary)
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("识别结果与逐词对比").font(.headline)
                            Spacer()
                            if let s = speech.lastScore {
                                Text("匹配度：\(s)%")
                                    .font(.headline)
                                    .foregroundStyle(s >= 80 ? .green : .orange)
                            }
                        }
                        if !speech.recognizedText.isEmpty {
                            Text(speech.recognizedText).padding(8).frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.secondary.opacity(0.06), in: RoundedRectangle(cornerRadius: 8))
                        }
                        if !speech.diffTokens.isEmpty {
                            FlowChipsLayout(spacing: 8) {
                                ForEach(speech.diffTokens) { token in
                                    Text(token.text)
                                        .font(.callout.weight(.medium))
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 5)
                                        .background(token.status == .matched ? Color.green.opacity(0.18) : Color.red.opacity(0.18),
                                                    in: RoundedRectangle(cornerRadius: 8))
                                        .foregroundStyle(token.status == .matched ? .green : .red)
                                }
                            }
                        }
                    }
                    .padding(18)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.secondary.opacity(0.05), in: RoundedRectangle(cornerRadius: 16))
                }
                Spacer()
            }
            .padding(24)
        }
    }
}
