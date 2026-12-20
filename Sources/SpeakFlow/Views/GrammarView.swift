import SwiftUI

struct GrammarView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var selectedID: String = GrammarData.lessons.first?.id ?? ""

    private var lesson: GrammarLesson {
        GrammarData.lessons.first { $0.id == selectedID } ?? GrammarData.lessons[0]
    }

    var body: some View {
        HStack(spacing: 0) {
            List(GrammarData.lessons, selection: $selectedID) { item in
                HStack {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(item.title).font(.headline)
                        Text(item.levelTag)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    if store.stats.completedGrammarIDs.contains(item.id) {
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
                VStack(alignment: .leading, spacing: 20) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(lesson.title)
                                .font(.largeTitle.bold())
                            Text(lesson.subtitle)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        let done = store.stats.completedGrammarIDs.contains(lesson.id)
                        Button {
                            store.markGrammarCompleted(lesson.id)
                        } label: {
                            Label(done ? "已掌握本课" : "完成本课 +30 XP", systemImage: done ? "checkmark.seal.fill" : "seal")
                        }
                        .sfGlassButton(prominent: true)
                        .tint(done ? .green : .accentColor)
                    }

                    // Formula highlight
                    VStack(alignment: .leading, spacing: 6) {
                        Text("核心公式")
                            .font(.caption.bold())
                            .foregroundStyle(Color.accentColor)
                        Text(lesson.formula)
                            .font(.title3.bold())
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.accentColor.opacity(0.10), in: RoundedRectangle(cornerRadius: 14))

                    Text(lesson.explanation)
                        .font(.body)

                    // Key rules
                    VStack(alignment: .leading, spacing: 8) {
                        Text("用法要点")
                            .font(.headline)
                        ForEach(lesson.usagePoints, id: \.self) { point in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(.green)
                                    .font(.caption)
                                    .padding(.top, 3)
                                Text(point)
                            }
                        }
                    }
                    .padding(18)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))

                    // Common mistakes
                    if !lesson.mistakes.isEmpty {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("初学者常见误区")
                                .font(.headline)
                            ForEach(lesson.mistakes) { m in
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("✗ \(m.wrong)")
                                        .foregroundStyle(.red)
                                        .font(.callout)
                                    Text("✓ \(m.right)")
                                        .foregroundStyle(.green)
                                        .font(.callout.weight(.semibold))
                                    Text(m.note)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                .padding(12)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.secondary.opacity(0.06), in: RoundedRectangle(cornerRadius: 10))
                            }
                        }
                    }

                    // Audio examples
                    VStack(alignment: .leading, spacing: 10) {
                        Text("口语例句（点击朗读）")
                            .font(.headline)
                        ForEach(lesson.examples) { ex in
                            Button {
                                speech.speak(ex.english, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                            } label: {
                                HStack {
                                    VStack(alignment: .leading, spacing: 3) {
                                        Text(ex.english)
                                            .font(.body.weight(.semibold))
                                            .foregroundStyle(.primary)
                                        Text(ex.chinese)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    Spacer()
                                    Image(systemName: "speaker.wave.2.fill")
                                        .foregroundStyle(Color.accentColor)
                                }
                                .padding(12)
                                .sfHoverCard(cornerRadius: 12, tint: .accentColor)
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
