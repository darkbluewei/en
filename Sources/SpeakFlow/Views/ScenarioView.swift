import SwiftUI

struct ScenarioView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService
    @State private var selectedID: String = ""
   @State private var activeLineID: String? = nil

    private var dialogue: ScenarioDialogue {
        store.scenarioDialogues.first { $0.id == selectedID } ?? store.scenarioDialogues[0]
    }

    var body: some View {
        HStack(spacing: 0) {
            List(store.scenarioDialogues, selection: $selectedID) { item in
                HStack {
                    Image(systemName: item.icon)
                        .foregroundStyle(store.stats.completedScenarioIDs.contains(item.id) ? Color.green : Color.accentColor)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(item.title).font(.headline)
                        Text(item.subtitle).font(.caption2).foregroundStyle(.secondary).lineLimit(1)
                    }
                    Spacer()
                    if store.stats.completedScenarioIDs.contains(item.id) {
                        Image(systemName: "checkmark.circle.fill").foregroundStyle(Color.green)
                    }
                }
                .padding(.vertical, 4).tag(item.id)
            }
            .frame(width: 255)
            .scrollContentBackground(.hidden)

            Divider()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(dialogue.title).font(.largeTitle.bold())
                            Text("学习目标：\(dialogue.goal)").foregroundStyle(.secondary)
                        }
                        Spacer()
                        let done = store.stats.completedScenarioIDs.contains(dialogue.id)
                        Button { store.markScenarioCompleted(dialogue.id) } label: {
                            Label(done ? "已练完" : "标记已掌握 +25 XP", systemImage: done ? "checkmark.seal.fill" : "seal")
                        }
                        .sfGlassButton(prominent: true)
                        .tint(done ? .green : .accentColor)
                    }

                    ForEach(dialogue.lines) { line in
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text(line.speaker).font(.caption.bold())
                                    .padding(.horizontal, 8).padding(.vertical, 3)
                                    .background(Color.accentColor.opacity(0.15), in: Capsule())
                                    .foregroundStyle(Color.accentColor)
                                Spacer()
                                Button {
                                    speech.speakSlowly(line.english, accent: store.aiConfig.preferredAccent)
                                } label: { Label("慢读", systemImage: "tortoise") }.sfGlassButton(prominent: false).controlSize(.small)

                                Button {
                                    if speech.isRecording && activeLineID == line.id {
                                        speech.stopRecording(targetText: line.english)
                                        if let s = speech.lastScore { store.recordShadowingScore(for: nil, score: s) }
                                    } else {
                                        activeLineID = line.id
                                        speech.startRecording(accent: store.aiConfig.preferredAccent)
                                    }
                                } label: {
                                    Label(speech.isRecording && activeLineID == line.id ? "停止打分" : "跟读",
                                          systemImage: speech.isRecording && activeLineID == line.id ? "stop.circle.fill" : "mic.fill")
                                }
                                .sfGlassButton(prominent: true)
                                .tint(speech.isRecording && activeLineID == line.id ? .red : .accentColor)
                                .controlSize(.small)
                            }

                            SpeakableText(text: line.english, font: .title3.weight(.semibold))
                            Text(line.chinese).font(.subheadline).foregroundStyle(.secondary)
                            Text("提示：\(line.tip)").font(.caption).foregroundStyle(.secondary)

                            if activeLineID == line.id && (!speech.recognizedText.isEmpty || speech.lastScore != nil) {
                                HStack {
                                    Text("识别：\(speech.recognizedText)").font(.caption)
                                    Spacer()
                                    if let s = speech.lastScore {
                                        Text("准确度 \(s)%").font(.caption.bold()).foregroundStyle(s >= 80 ? Color.green : Color.orange)
                                    }
                                }
                                .padding(8).background(Color.secondary.opacity(0.08), in: RoundedRectangle(cornerRadius: 8))
                            }
                        }
                        .padding(16)
                        .sfHoverCard(cornerRadius: 14, tint: .teal)
                    }
                    let related = store.relatedWords(for: dialogue)
                    if !related.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("本场景出现的词库词条（点击跳转到词典详解）").font(.headline)
                            FlowChipsLayout(spacing: 8) {
                                ForEach(related) { rw in
                                    Button { store.openWordInDictionary(rw) } label: {
                                        Label("\(rw.word) · \(rw.meaning)", systemImage: "books.vertical")
                                    }.sfGlassButton(prominent: false).controlSize(.small)
                                }
                            }
                        }
                        .padding(16)
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))
                    }
                }
                .padding(24)
            }
            .scrollContentBackground(.hidden)
        }
        .onAppear { if let t = store.targetScenarioID { selectedID = t; store.targetScenarioID = nil } else if selectedID.isEmpty { selectedID = store.scenarioDialogues.first?.id ?? "" } }
    }
}
