import SwiftUI

struct ScenarioView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var selectedID: String = ScenarioData.dialogues.first?.id ?? ""
    @State private var activeLineID: UUID? = nil

    private var dialogue: ScenarioDialogue {
        ScenarioData.dialogues.first { $0.id == selectedID } ?? ScenarioData.dialogues[0]
    }

    var body: some View {
        HStack(spacing: 0) {
            List(ScenarioData.dialogues, selection: $selectedID) { item in
                HStack {
                    Image(systemName: item.icon)
                        .foregroundStyle(store.stats.completedScenarioIDs.contains(item.id) ? .green : .accentColor)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(item.title).font(.headline)
                        Text(item.subtitle)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                    Spacer()
                    if store.stats.completedScenarioIDs.contains(item.id) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                    }
                }
                .padding(.vertical, 4)
                .tag(item.id)
            }
            .frame(width: 250)
            .scrollContentBackground(.hidden)

            Divider()

            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(dialogue.title)
                                .font(.largeTitle.bold())
                            Text("学习目标：\(dialogue.goal)")
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        let done = store.stats.completedScenarioIDs.contains(dialogue.id)
                        Button {
                            store.markScenarioCompleted(dialogue.id)
                        } label: {
                            Label(done ? "已练完" : "标记已掌握 +25 XP", systemImage: done ? "checkmark.seal.fill" : "seal")
                        }
                        .sfGlassButton(prominent: true)
                        .tint(done ? .green : .accentColor)
                    }

                    ForEach(dialogue.lines) { line in
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text(line.speaker)
                                    .font(.caption.bold())
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 3)
                                    .background(Color.accentColor.opacity(0.15), in: Capsule())
                                    .foregroundStyle(Color.accentColor)
                                Spacer()
                                Button {
                                    speech.speak(line.english, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                                } label: {
                                    Label("朗读", systemImage: "speaker.wave.2")
                                }
                                .sfGlassButton(prominent: false)
                                .controlSize(.small)

                                Button {
                                    if speech.isRecording && activeLineID == line.id {
                                        speech.stopRecording(targetText: line.english)
                                        if let score = speech.lastScore {
                                            store.recordShadowingScore(for: nil, score: score)
                                        }
                                    } else {
                                        activeLineID = line.id
                                        speech.startRecording(accent: store.aiConfig.preferredAccent)
                                    }
                                } label: {
                                    Label(
                                        speech.isRecording && activeLineID == line.id ? "停止打分" : "跟读",
                                        systemImage: speech.isRecording && activeLineID == line.id ? "stop.circle.fill" : "mic.fill"
                                    )
                                }
                                .sfGlassButton(prominent: true)
                                .tint(speech.isRecording && activeLineID == line.id ? .red : .accentColor)
                                .controlSize(.small)
                            }

                            Text(line.english)
                                .font(.title3.weight(.semibold))
                            Text(line.chinese)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            Text("提示：\(line.tip)")
                                .font(.caption)
                                .foregroundStyle(.secondary)

                            if activeLineID == line.id && (!speech.recognizedText.isEmpty || speech.lastScore != nil) {
                                HStack {
                                    Text("识别：\(speech.recognizedText)")
                                        .font(.caption)
                                    Spacer()
                                    if let s = speech.lastScore {
                                        Text("准确度 \(s)%")
                                            .font(.caption.bold())
                                            .foregroundStyle(s >= 80 ? .green : .orange)
                                    }
                                }
                                .padding(8)
                                .background(Color.secondary.opacity(0.08), in: RoundedRectangle(cornerRadius: 8))
                            }
                        }
                        .padding(16)
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))
                    }
                }
                .padding(24)
            }
        }
    }
}
