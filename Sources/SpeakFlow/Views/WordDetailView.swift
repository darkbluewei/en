import SwiftUI

struct WordDetailView: View {
    let word: WordItem
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService
    @State private var activeExampleID: UUID? = nil

    private var liveWord: WordItem {
        store.words.first(where: { $0.id == word.id }) ?? word
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header Card
                VStack(alignment: .leading, spacing: 12) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(spacing: 8) {
                                Text(liveWord.category.rawValue)
                                    .font(.caption.bold())
                                    .padding(.horizontal, 9)
                                    .padding(.vertical, 3)
                                    .background(Color.accentColor.opacity(0.15), in: Capsule())
                                    .foregroundStyle(Color.accentColor)
                                Text(liveWord.partOfSpeech)
                                    .font(.caption)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 3)
                                    .background(Color.secondary.opacity(0.12), in: Capsule())
                                Text(liveWord.register.rawValue)
                                    .font(.caption)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 3)
                                    .background(Color.purple.opacity(0.12), in: Capsule())
                                    .foregroundStyle(Color.purple)
                            }

                            SpeakableText(
                                text: liveWord.word,
                                font: .system(size: 36, weight: .bold, design: .rounded),
                                showIcon: true
                            )
                        }

                        Spacer()

                        Button {
                            store.toggleBookmark(liveWord)
                        } label: {
                            Image(systemName: liveWord.isBookmarked ? "bookmark.fill" : "bookmark")
                                .font(.title2)
                                .foregroundStyle(liveWord.isBookmarked ? Color.orange : Color.secondary)
                        }
                        .buttonStyle(.plain)
                        .help(liveWord.isBookmarked ? "取消收藏" : "加入收藏夹")
                    }

                    // Dual phonetics + playback controls
                    HStack(spacing: 16) {
                        if !liveWord.phoneticUS.isEmpty {
                            Button { speech.speak(liveWord.word, accent: "en-US", rate: store.aiConfig.speechRate) } label: {
                                Label("美音 \(liveWord.phoneticUS)", systemImage: "speaker.wave.2.fill")
                            }
                            .sfGlassButton(prominent: true)
                        }
                        if !liveWord.phoneticUK.isEmpty {
                            Button { speech.speak(liveWord.word, accent: "en-GB", rate: store.aiConfig.speechRate) } label: {
                                Label("英音 \(liveWord.phoneticUK)", systemImage: "speaker.wave.2")
                            }
                            .sfGlassButton(prominent: false)
                        }
                        Button { speech.speakSlowly(liveWord.word, accent: store.aiConfig.preferredAccent) } label: {
                            Label("慢速读", systemImage: "tortoise.fill")
                        }
                        .sfGlassButton(prominent: false)
                    }

                    Divider()

                    Text(liveWord.meaning)
                        .font(.title2.weight(.semibold))
                }
                .padding(22)
                .sfHoverCard(cornerRadius: 18, tint: .accentColor)

                // Detailed explanation
                if !liveWord.detailedExplanation.isEmpty {
                    DetailSectionBox(title: "详细解释", icon: "text.alignleft", tint: .blue) {
                        Text(liveWord.detailedExplanation)
                            .font(.body)
                            .lineSpacing(4)
                    }
                }

                // Usage & grammar patterns
                if !liveWord.usage.isEmpty {
                    DetailSectionBox(title: "用法与固定搭配", icon: "wrench.and.screwdriver.fill", tint: .indigo) {
                        Text(liveWord.usage)
                            .font(.body)
                            .lineSpacing(4)
                    }
                }

                // Scenarios
                if !liveWord.scenarios.isEmpty {
                    DetailSectionBox(title: "适用场景", icon: "mappin.and.ellipse", tint: .teal) {
                        FlowChipsLayout(spacing: 8) {
                            ForEach(liveWord.scenarios, id: \.self) { s in
                                Text(s)
                                    .font(.callout.weight(.medium))
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(Color.teal.opacity(0.14), in: Capsule())
                                    .foregroundStyle(Color.teal)
                            }
                        }
                    }
                }

                // Multi-scenario examples with click-to-speak & shadowing
                if !liveWord.examples.isEmpty {
                    DetailSectionBox(title: "场景例句（点击英文即可朗读，也可直接跟读打分）", icon: "quote.bubble.fill", tint: .green) {
                        VStack(alignment: .leading, spacing: 12) {
                            ForEach(liveWord.examples) { ex in
                                VStack(alignment: .leading, spacing: 6) {
                                    HStack {
                                        Text(ex.context)
                                            .font(.caption2.bold())
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 2)
                                            .background(Color.green.opacity(0.14), in: Capsule())
                                            .foregroundStyle(Color.green)
                                        Spacer()
                                        Button {
                                            speech.speakSlowly(ex.english, accent: store.aiConfig.preferredAccent)
                                        } label: {
                                            Label("慢读", systemImage: "tortoise")
                                                .font(.caption)
                                        }
                                        .buttonStyle(.plain)
                                        .foregroundStyle(Color.secondary)

                                        Button {
                                            if speech.isRecording && activeExampleID == ex.id {
                                                speech.stopRecording(targetText: ex.english)
                                                if let s = speech.lastScore {
                                                    store.recordShadowingScore(for: liveWord, score: s)
                                                }
                                            } else {
                                                activeExampleID = ex.id
                                                speech.startRecording(accent: store.aiConfig.preferredAccent)
                                            }
                                        } label: {
                                            Label(
                                                speech.isRecording && activeExampleID == ex.id ? "停止评分" : "跟读",
                                                systemImage: speech.isRecording && activeExampleID == ex.id ? "stop.circle.fill" : "mic.fill"
                                            )
                                            .font(.caption.weight(.semibold))
                                            .foregroundStyle(speech.isRecording && activeExampleID == ex.id ? Color.red : Color.accentColor)
                                        }
                                        .buttonStyle(.plain)
                                    }

                                    SpeakableText(text: ex.english, font: .body.weight(.semibold))
                                    Text(ex.chinese)
                                        .font(.callout)
                                        .foregroundStyle(.secondary)

                                    if activeExampleID == ex.id && (!speech.recognizedText.isEmpty || speech.lastScore != nil) {
                                        HStack {
                                            Text("识别：\(speech.recognizedText)")
                                                .font(.caption)
                                            Spacer()
                                            if let score = speech.lastScore {
                                                Text("\(score)%")
                                                    .font(.caption.bold())
                                                    .foregroundStyle(score >= 80 ? Color.green : Color.orange)
                                            }
                                        }
                                        .padding(8)
                                        .background(Color.secondary.opacity(0.08), in: RoundedRectangle(cornerRadius: 8))
                                    }
                                }
                                .padding(12)
                                .background(Color.primary.opacity(0.03), in: RoundedRectangle(cornerRadius: 12))
                            }
                        }
                    }
                }

                // Synonyms & Antonyms
                if !liveWord.synonyms.isEmpty {
                    DetailSectionBox(title: "近义词 / 近义表达（点击英文即朗读）", icon: "arrow.triangle.branch", tint: .orange) {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(liveWord.synonyms) { syn in
                                HStack(alignment: .top, spacing: 10) {
                                    SpeakableChip(text: syn.english, tint: .orange)
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(syn.meaning).font(.callout.weight(.medium))
                                        Text(syn.nuance).font(.caption).foregroundStyle(.secondary)
                                    }
                                }
                            }
                        }
                    }
                }

                if !liveWord.antonyms.isEmpty {
                    DetailSectionBox(title: "反义词 / 反义表达（点击英文即朗读）", icon: "arrow.left.arrow.right", tint: .red) {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(liveWord.antonyms) { ant in
                                HStack(alignment: .top, spacing: 10) {
                                    SpeakableChip(text: ant.english, tint: .red)
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(ant.meaning).font(.callout.weight(.medium))
                                        Text(ant.nuance).font(.caption).foregroundStyle(.secondary)
                                    }
                                }
                            }
                        }
                    }
                }

                // Spoken tip & Common Mistake
                if !liveWord.spokenTip.isEmpty || liveWord.commonMistake != nil {
                    DetailSectionBox(title: "发音连读与避坑指南", icon: "lightbulb.fill", tint: .yellow) {
                        VStack(alignment: .leading, spacing: 10) {
                            if !liveWord.spokenTip.isEmpty {
                                HStack(alignment: .top, spacing: 8) {
                                    Image(systemName: "waveform").foregroundStyle(Color.accentColor)
                                    Text(liveWord.spokenTip).font(.callout)
                                }
                            }
                            if let m = liveWord.commonMistake {
                                VStack(alignment: .leading, spacing: 4) {
                                    HStack(spacing: 6) {
                                        Text("✗").foregroundStyle(Color.red).bold()
                                        SpeakableText(text: m.wrong, font: .callout, color: .red, showIcon: false)
                                    }
                                    HStack(spacing: 6) {
                                        Text("✓").foregroundStyle(Color.green).bold()
                                        SpeakableText(text: m.right, font: .callout.weight(.semibold), color: .green)
                                    }
                                    Text(m.reason).font(.caption).foregroundStyle(.secondary)
                                }
                                .padding(10)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.secondary.opacity(0.06), in: RoundedRectangle(cornerRadius: 10))
                            }
                        }
                    }
                }

                // Cross-module links (connect Dictionary <-> Shadowing / Foundation / Grammar / Scenario / AI Tutor!)
                DetailSectionBox(title: "跨模块联动学习", icon: "link.circle.fill", tint: .purple) {
                    FlowChipsLayout(spacing: 10) {
                        Button { store.openWordInShadowing(liveWord) } label: {
                            Label("去口语跟读练这词", systemImage: "waveform.badge.mic")
                        }.sfGlassButton(prominent: false)

                        Button { store.askAITutor(about: liveWord) } label: {
                            Label("让 AI 私教用这词编对话", systemImage: "sparkles")
                        }.sfGlassButton(prominent: false)

                        if let topic = store.relatedFoundationTopic(for: liveWord) {
                            Button { store.openFoundation(topicID: topic.id) } label: {
                                Label("基础课：\(topic.title)", systemImage: "textformat.123")
                            }.sfGlassButton(prominent: false)
                        }
                        if let g = store.relatedGrammarLesson(for: liveWord) {
                            Button { store.openGrammar(lessonID: g.id) } label: {
                                Label("语法课：\(g.title)", systemImage: "text.book.closed.fill")
                            }.sfGlassButton(prominent: false)
                        }
                        if let s = store.relatedScenario(for: liveWord) {
                            Button { store.openScenario(scenarioID: s.id) } label: {
                                Label("场景：\(s.title)", systemImage: "person.2.wave.2.fill")
                            }.sfGlassButton(prominent: false)
                        }
                    }
                }
            }
            .padding(22)
        }
    }
}

private struct DetailSectionBox<Content: View>: View {
    let title: String
    let icon: String
    let tint: Color
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 7) {
                Image(systemName: icon).foregroundStyle(tint)
                Text(title).font(.headline)
            }
            content()
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.primary.opacity(0.07), lineWidth: 0.75)
        )
    }
}
