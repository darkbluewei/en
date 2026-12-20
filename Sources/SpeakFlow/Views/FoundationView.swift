import SwiftUI

struct FoundationView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var selectedTopicID: String = ""
    @State private var detailEntry: FoundationEntry? = nil

    private var activeTopic: FoundationTopic {
        store.foundationTopics.first { $0.id == selectedTopicID } ?? store.foundationTopics[0]
    }

    var body: some View {
        HStack(spacing: 0) {
            List(store.foundationTopics, selection: $selectedTopicID) { topic in
                HStack {
                    Image(systemName: topic.icon)
                        .foregroundStyle(store.stats.completedFoundationIDs.contains(topic.id) ? Color.green : Color.accentColor)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(topic.title).font(.headline)
                        Text(topic.subtitle).font(.caption2).foregroundStyle(.secondary).lineLimit(1)
                    }
                    Spacer()
                    if store.stats.completedFoundationIDs.contains(topic.id) {
                        Image(systemName: "checkmark.circle.fill").foregroundStyle(Color.green)
                    }
                }
                .padding(.vertical, 4)
                .tag(topic.id)
            }
            .frame(width: 255)
            .scrollContentBackground(.hidden)

            Divider()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(activeTopic.title).font(.largeTitle.bold())
                            Text(activeTopic.subtitle).foregroundStyle(.secondary)
                        }
                        Spacer()
                        let done = store.stats.completedFoundationIDs.contains(activeTopic.id)
                        Button {
                            store.markFoundationCompleted(activeTopic.id)
                        } label: {
                            Label(done ? "已学完" : "标记完成 +25 XP", systemImage: done ? "checkmark.seal.fill" : "seal")
                        }
                        .sfGlassButton(prominent: true)
                        .tint(done ? .green : .accentColor)
                    }

                    HStack(alignment: .top, spacing: 10) {
                        Image(systemName: "lightbulb.fill").foregroundStyle(Color.yellow)
                        Text(activeTopic.usageGuide).font(.callout)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.accentColor.opacity(0.08), in: RoundedRectangle(cornerRadius: 12))

                    Text("点击卡片直接朗读；点击右下角「详解」查看用法、例句与易混淆词。")
                        .font(.caption).foregroundStyle(.secondary)

                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 220), spacing: 14)], spacing: 14) {
                        ForEach(activeTopic.entries) { entry in
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Text(entry.display)
                                        .font(.title3.bold())
                                        .foregroundStyle(Color.accentColor)
                                    Spacer()
                                    Button {
                                        speech.speak(entry.english, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                                    } label: {
                                        Image(systemName: "speaker.wave.2.fill")
                                    }
                                    .buttonStyle(.plain)
                                    .foregroundStyle(Color.accentColor)
                                }

                                SpeakableText(text: entry.english, font: .headline)
                                Text(entry.phonetic).font(.caption).foregroundStyle(.secondary)
                                Text(entry.meaning).font(.subheadline.weight(.medium))

                                Spacer(minLength: 2)

                                HStack {
                                    Text(entry.tip).font(.caption2).foregroundStyle(.secondary).lineLimit(1)
                                    Spacer()
                                    Button("详解") {
                                        detailEntry = entry
                                    }
                                    .font(.caption.bold())
                                    .buttonStyle(.plain)
                                    .foregroundStyle(Color.accentColor)
                                }
                            }
                            .padding(14)
                            .frame(maxWidth: .infinity, minHeight: 140, alignment: .topLeading)
                            .sfHoverCard(cornerRadius: 14, tint: .accentColor)
                        }
                    }
                }
                .padding(24)
            }
            .scrollContentBackground(.hidden)
        }
        .onAppear { if let t = store.targetFoundationTopicID { selectedTopicID = t; store.targetFoundationTopicID = nil } else if selectedTopicID.isEmpty { selectedTopicID = store.foundationTopics.first?.id ?? "" } }
        .sheet(item: $detailEntry) { entry in
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("\(entry.display) · 词条详解").font(.headline)
                    Spacer()
                    Button("关闭") { detailEntry = nil }.sfGlassButton(prominent: false)
                }
                Divider()

                SpeakableText(text: entry.english, font: .system(size: 32, weight: .bold, design: .rounded))
                Text("\(entry.phonetic)  ·  \(entry.meaning)").font(.title3).foregroundStyle(.secondary)

                HStack(spacing: 10) {
                    Button { speech.speak(entry.english, accent: "en-US", rate: store.aiConfig.speechRate) } label: { Label("美音", systemImage: "speaker.wave.2.fill") }.sfGlassButton(prominent: true)
                    Button { speech.speak(entry.english, accent: "en-GB", rate: store.aiConfig.speechRate) } label: { Label("英音", systemImage: "speaker.wave.2") }.sfGlassButton(prominent: false)
                    Button { speech.speakSlowly(entry.english, accent: store.aiConfig.preferredAccent) } label: { Label("慢速", systemImage: "tortoise.fill") }.sfGlassButton(prominent: false)
                }

                GroupBox("用法说明") {
                    Text(entry.usage).frame(maxWidth: .infinity, alignment: .leading).padding(4)
                }
                GroupBox("场景例句（点击朗读）") {
                    VStack(alignment: .leading, spacing: 4) {
                        SpeakableText(text: entry.example, font: .body.weight(.semibold))
                        Text(entry.exampleCN).font(.callout).foregroundStyle(.secondary)
                    }.frame(maxWidth: .infinity, alignment: .leading).padding(4)
                }
                if !entry.related.isEmpty {
                    GroupBox("相关 / 易混淆词（点击朗读）") {
                        FlowChipsLayout(spacing: 8) {
                            ForEach(entry.related, id: \.self) { r in SpeakableChip(text: r, tint: .purple) }
                        }.padding(4)
                    }
                }
                if let matched = store.matchingWord(for: entry.english) {
                    Button {
                        detailEntry = nil
                        store.openWordInDictionary(matched)
                    } label: {
                        Label("在词典词库中打开「\(matched.word)」完整详解", systemImage: "books.vertical.fill")
                    }.sfGlassButton(prominent: true)
                }
                Text("提示：\(entry.tip)").font(.caption).foregroundStyle(.secondary)
                Spacer()
            }
            .padding(24)
            .frame(width: 520, height: 480)
        }
    }
}
