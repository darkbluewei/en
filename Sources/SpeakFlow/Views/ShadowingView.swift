import SwiftUI

struct ShadowingView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var selectedWordId: UUID? = nil
    @State private var practiceSentenceMode = true

    private var selectedWord: WordItem? {
        if let id = selectedWordId, let match = store.words.first(where: { $0.id == id }) {
            return match
        }
        return store.words.first
    }

    private var targetText: String {
        guard let w = selectedWord else { return "" }
        return practiceSentenceMode && !w.exampleSentence.isEmpty ? w.exampleSentence : w.word
    }

    var body: some View {
        HStack(spacing: 0) {
            // Left word selector list
            List(store.words, selection: $selectedWordId) { item in
                VStack(alignment: .leading, spacing: 3) {
                    HStack {
                        Text(item.word)
                            .font(.headline)
                        Spacer()
                        if let score = item.lastScore {
                            Text("\(score)%")
                                .font(.caption2.weight(.semibold))
                                .foregroundStyle(score >= 80 ? .green : .orange)
                        }
                    }
                    Text(item.meaning)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
                .padding(.vertical, 3)
            }
            .frame(width: 240)

            Divider()

            // Right practice studio
            VStack(spacing: 22) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("口语跟读打分")
                            .font(.largeTitle.bold())
                        Text("听原生示范，然后对着麦克风跟读，自动逐词对比")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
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
                    VStack(spacing: 14) {
                        Text(targetText)
                            .font(.system(size: practiceSentenceMode ? 24 : 36, weight: .bold, design: .rounded))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)

                        Text(practiceSentenceMode ? word.exampleTranslation : "\(word.phonetic) · \(word.meaning)")
                            .font(.body)
                            .foregroundStyle(.secondary)

                        if !word.spokenTip.isEmpty {
                            Text("发音提示：\(word.spokenTip)")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.secondary.opacity(0.08), in: Capsule())
                        }
                    }
                    .padding(28)
                    .frame(maxWidth: .infinity)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 18))

                    // Controls
                    HStack(spacing: 18) {
                        Button {
                            speech.speak(targetText, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                        } label: {
                            Label("听示范", systemImage: "speaker.wave.2.fill")
                                .frame(minWidth: 110)
                        }
                        .buttonStyle(.bordered)
                        .controlSize(.large)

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
                            Label(
                                speech.isRecording ? "停止并评分" : "开始跟读",
                                systemImage: speech.isRecording ? "stop.circle.fill" : "mic.fill"
                            )
                            .frame(minWidth: 140)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(speech.isRecording ? .red : .accentColor)
                        .controlSize(.large)
                    }

                    if !speech.statusMessage.isEmpty {
                        Text(speech.statusMessage)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    // Live transcript & diff result
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("识别结果")
                                .font(.headline)
                            Spacer()
                            if let score = speech.lastScore {
                                Text("匹配度：\(score)%")
                                    .font(.headline)
                                    .foregroundStyle(score >= 80 ? .green : (score >= 50 ? .orange : .red))
                            }
                        }

                        if !speech.recognizedText.isEmpty {
                            Text(speech.recognizedText)
                                .font(.body)
                                .padding(10)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.secondary.opacity(0.06), in: RoundedRectangle(cornerRadius: 10))
                        } else {
                            Text("点击「开始跟读」后对着麦克风朗读目标内容。")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        if !speech.diffTokens.isEmpty {
                            Text("逐词对比（绿色=识别正确，红色=漏读或偏差）")
                                .font(.caption)
                                .foregroundStyle(.secondary)

                            FlowLayout(spacing: 8) {
                                ForEach(speech.diffTokens) { token in
                                    Text(token.text)
                                        .font(.callout.weight(.medium))
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 5)
                                        .background(
                                            token.status == .matched
                                                ? Color.green.opacity(0.18)
                                                : Color.red.opacity(0.18),
                                            in: RoundedRectangle(cornerRadius: 8)
                                        )
                                        .foregroundStyle(token.status == .matched ? .green : .red)
                                }
                            }
                        }
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.secondary.opacity(0.05), in: RoundedRectangle(cornerRadius: 16))
                }

                Spacer()
            }
            .padding(24)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

// Simple wrapping layout for diff chips
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > maxWidth && x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
        return CGSize(width: maxWidth, height: y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX
        var y = bounds.minY
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > bounds.maxX && x > bounds.minX {
                x = bounds.minX
                y += rowHeight + spacing
                rowHeight = 0
            }
            subview.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}
