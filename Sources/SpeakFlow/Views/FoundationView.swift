import SwiftUI

struct FoundationView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var selectedTopicID: String = FoundationData.topics.first?.id ?? ""

    private var activeTopic: FoundationTopic {
        FoundationData.topics.first { $0.id == selectedTopicID } ?? FoundationData.topics[0]
    }

    var body: some View {
        HStack(spacing: 0) {
            List(FoundationData.topics, selection: $selectedTopicID) { topic in
                HStack {
                    Image(systemName: topic.icon)
                        .foregroundStyle(store.stats.completedFoundationIDs.contains(topic.id) ? .green : .accentColor)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(topic.title).font(.headline)
                        Text(topic.subtitle)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                    Spacer()
                    if store.stats.completedFoundationIDs.contains(topic.id) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                    }
                }
                .padding(.vertical, 4)
                .tag(topic.id)
            }
            .frame(width: 260)

            Divider()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(activeTopic.title)
                                .font(.largeTitle.bold())
                            Text(activeTopic.subtitle)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        let done = store.stats.completedFoundationIDs.contains(activeTopic.id)
                        Button {
                            store.markFoundationCompleted(activeTopic.id)
                        } label: {
                            Label(done ? "已学完" : "标记完成 +25 XP", systemImage: done ? "checkmark.seal.fill" : "seal")
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(done ? .green : .accentColor)
                    }

                    // Usage guide box
                    HStack(alignment: .top, spacing: 10) {
                        Image(systemName: "lightbulb.fill")
                            .foregroundStyle(.yellow)
                        Text(activeTopic.usageGuide)
                            .font(.callout)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.accentColor.opacity(0.08), in: RoundedRectangle(cornerRadius: 12))

                    Text("点击任意卡片即可听原生发音：")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 200), spacing: 12)], spacing: 12) {
                        ForEach(activeTopic.entries) { entry in
                            Button {
                                speech.speak(entry.english, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                            } label: {
                                VStack(alignment: .leading, spacing: 6) {
                                    HStack {
                                        Text(entry.display)
                                            .font(.title3.bold())
                                            .foregroundStyle(Color.accentColor)
                                        Spacer()
                                        Image(systemName: "speaker.wave.2.fill")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    Text(entry.english)
                                        .font(.headline)
                                        .foregroundStyle(.primary)
                                    Text(entry.phonetic)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                    Text(entry.meaning)
                                        .font(.subheadline.weight(.medium))
                                        .foregroundStyle(.primary)
                                    if !entry.tip.isEmpty {
                                        Text(entry.tip)
                                            .font(.caption2)
                                            .foregroundStyle(.secondary)
                                            .lineLimit(2)
                                    }
                                }
                                .padding(14)
                                .frame(maxWidth: .infinity, minHeight: 125, alignment: .topLeading)
                                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))
                                .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.primary.opacity(0.06), lineWidth: 1))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(24)
            }
        }
    }
}
