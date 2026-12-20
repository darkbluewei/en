import SwiftUI

struct GrammarView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService
    @State private var selectedID: String = ""

    private var lesson: GrammarLesson {
        store.grammarLessons.first { $0.id == selectedID } ?? store.grammarLessons[0]
    }

    var body: some View {
        HStack(spacing: 0) {
            List(store.grammarLessons, selection: $selectedID) { item in
                HStack {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(item.title).font(.headline)
                        Text(item.levelTag).font(.caption2).foregroundStyle(.secondary)
                    }
                    Spacer()
                    if store.stats.completedGrammarIDs.contains(item.id) {
                        Image(systemName: "checkmark.circle.fill").foregroundStyle(Color.green)
                    }
                }
                .padding(.vertical, 4).tag(item.id)
            }
            .frame(width: 255)
            .scrollContentBackground(.hidden)

            Divider()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(lesson.title).font(.largeTitle.bold())
                            Text(lesson.subtitle).foregroundStyle(.secondary)
                        }
                        Spacer()
                        let done = store.stats.completedGrammarIDs.contains(lesson.id)
                        Button { store.markGrammarCompleted(lesson.id) } label: {
                            Label(done ? "已掌握本课" : "完成本课 +30 XP", systemImage: done ? "checkmark.seal.fill" : "seal")
                        }
                        .sfGlassButton(prominent: true)
                        .tint(done ? .green : .accentColor)
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        Text("核心公式").font(.caption.bold()).foregroundStyle(Color.accentColor)
                        Text(lesson.formula).font(.title3.bold())
                    }
                    .padding(16).frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.accentColor.opacity(0.10), in: RoundedRectangle(cornerRadius: 14))

                    Text(lesson.explanation).font(.body)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("用法要点").font(.headline)
                        ForEach(lesson.usagePoints, id: \.self) { point in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "checkmark.circle.fill").foregroundStyle(Color.green).font(.caption).padding(.top, 3)
                                Text(point)
                            }
                        }
                    }
                    .padding(18).frame(maxWidth: .infinity, alignment: .leading)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))

                    if !lesson.mistakes.isEmpty {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("初学者常见误区（点击正确例句朗读）").font(.headline)
                            ForEach(lesson.mistakes) { m in
                                VStack(alignment: .leading, spacing: 4) {
                                    HStack(spacing: 6) {
                                        Text("✗").foregroundStyle(Color.red).bold()
                                        SpeakableText(text: m.wrong, font: .callout, color: .red, showIcon: false)
                                    }
                                    HStack(spacing: 6) {
                                        Text("✓").foregroundStyle(Color.green).bold()
                                        SpeakableText(text: m.right, font: .callout.weight(.semibold), color: .green)
                                    }
                                    Text(m.note).font(.caption).foregroundStyle(.secondary)
                                }
                                .padding(12).frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.secondary.opacity(0.06), in: RoundedRectangle(cornerRadius: 10))
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        Text("口语例句（点击英文即可朗读）").font(.headline)
                        ForEach(lesson.examples) { ex in
                            VStack(alignment: .leading, spacing: 4) {
                                SpeakableText(text: ex.english, font: .body.weight(.semibold))
                                Text(ex.chinese).font(.caption).foregroundStyle(.secondary)
                            }
                            .padding(12).frame(maxWidth: .infinity, alignment: .leading)
                            .sfHoverCard(cornerRadius: 12, tint: .accentColor)
                        }
                    }
                }
                .padding(24)
            }
            .scrollContentBackground(.hidden)
        }
        .onAppear { if let t = store.targetGrammarLessonID { selectedID = t; store.targetGrammarLessonID = nil } else if selectedID.isEmpty { selectedID = store.grammarLessons.first?.id ?? "" } }
    }
}
