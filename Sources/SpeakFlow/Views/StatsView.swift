import SwiftUI

struct StatsView: View {
    @EnvironmentObject private var store: DataStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("学习统计").font(.largeTitle.bold())
                    Text("课程完成度、测验正确率、口语跟读与游戏最高分汇总").foregroundStyle(.secondary)
                }

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                    StatTile(title: "等级 / XP", value: "Lv.\(store.stats.level) (\(store.stats.xp))", icon: "star.fill", tint: .orange)
                    StatTile(title: "连续打卡", value: "\(store.stats.streakDays) 天", icon: "flame.fill", tint: .red)
                    StatTile(title: "测验正确率", value: "\(store.stats.quizAccuracy)%", icon: "checkmark.circle.fill", tint: .green)
                    StatTile(title: "平均跟读", value: "\(store.stats.averageScore)%", icon: "waveform", tint: .purple)
                }

                HStack(alignment: .top, spacing: 16) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("课程学习进度").font(.headline)
                        ProgressRow(title: "基础课堂", done: store.stats.completedFoundationIDs.count, total: FoundationData.topics.count)
                        ProgressRow(title: "语法与用法", done: store.stats.completedGrammarIDs.count, total: GrammarData.lessons.count)
                        ProgressRow(title: "场景对话", done: store.stats.completedScenarioIDs.count, total: ScenarioData.dialogues.count)
                        ProgressRow(title: "已掌握词条", done: store.masteredCount, total: max(1, store.words.count))
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))

                    VStack(alignment: .leading, spacing: 12) {
                        Text("游戏最高分").font(.headline)
                        HStack { Text("单词配对消消乐"); Spacer(); Text("\(store.stats.bestMatchScore) 分").bold() }
                        HStack { Text("句子拼装大师"); Spacer(); Text("\(store.stats.bestBuilderScore) 分").bold() }
                        HStack { Text("听力闪电战"); Spacer(); Text("\(store.stats.bestListeningScore) 分").bold() }
                        Divider()
                        HStack { Text("错题本待复习"); Spacer(); Text("\(store.wrongQuestionIDs.count) 题").foregroundStyle(.orange).bold() }
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
                }
            }
            .padding(28)
        }
    }
}

private struct StatTile: View {
    let title: String; let value: String; let icon: String; let tint: Color
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: icon).font(.title2).foregroundStyle(tint)
            Text(value).font(.title2.bold())
            Text(title).font(.caption).foregroundStyle(.secondary)
        }
        .padding(18).frame(maxWidth: .infinity, alignment: .leading)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}

private struct ProgressRow: View {
    let title: String; let done: Int; let total: Int
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack { Text(title); Spacer(); Text("\(done) / \(total)").font(.caption).foregroundStyle(.secondary) }
            ProgressView(value: Double(done), total: Double(max(1, total)))
        }
    }
}
