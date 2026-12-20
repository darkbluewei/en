import SwiftUI

struct DashboardView: View {
    @Binding var selectedTab: AppTab?
    @EnvironmentObject private var store: DataStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Hero banner
                HStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("初学者口语学院 · SpeakFlow v2")
                            .font(.largeTitle.bold())
                        Text("从数字/星期/月份打底，到语法用法、场景跟读、综合刷题与趣味游戏。")
                            .font(.body)
                            .foregroundStyle(.secondary)

                        HStack(spacing: 14) {
                            Label("Lv.\(store.stats.level)", systemImage: "star.circle.fill")
                                .foregroundStyle(.orange)
                                .font(.headline)
                            Label("连续 \(store.stats.streakDays) 天", systemImage: "flame.fill")
                                .foregroundStyle(.red)
                                .font(.headline)
                            Label("练习正确率 \(store.stats.quizAccuracy)%", systemImage: "checkmark.circle.fill")
                                .foregroundStyle(.green)
                                .font(.headline)
                        }
                        .padding(.top, 4)
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 6) {
                        Text("\(store.stats.xp) XP")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundStyle(Color.accentColor)
                        ProgressView(value: Double(store.stats.xpIntoCurrentLevel), total: 100)
                            .frame(width: 170)
                        Text("距下一级还差 \(100 - store.stats.xpIntoCurrentLevel) XP")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(24)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))

                Text("推荐学习路径")
                    .font(.title2.bold())

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                    DashboardCard(
                        title: "1. 基础课堂",
                        subtitle: "基数词、序数词、星期、月份、时间与救场句",
                        progress: "\(store.stats.completedFoundationIDs.count)/\(FoundationData.topics.count) 已学",
                        icon: "textformat.123", tint: .blue
                    ) { selectedTab = .foundation }

                    DashboardCard(
                        title: "2. 语法与用法",
                        subtitle: "be 动词、三单、in/on/at、冠词与礼貌请求",
                        progress: "\(store.stats.completedGrammarIDs.count)/\(GrammarData.lessons.count) 课完成",
                        icon: "text.book.closed.fill", tint: .indigo
                    ) { selectedTab = .grammar }

                    DashboardCard(
                        title: "3. 场景对话",
                        subtitle: "咖啡店、问路、酒店、初见与职场跟读",
                        progress: "\(store.stats.completedScenarioIDs.count)/\(ScenarioData.dialogues.count) 场景",
                        icon: "person.2.wave.2.fill", tint: .teal
                    ) { selectedTab = .scenarios }

                    DashboardCard(
                        title: "4. 综合练习中心",
                        subtitle: "选择题 / 填空题 / 判断题 / 自动打分与错题本",
                        progress: store.wrongQuestionIDs.isEmpty ? "无积压错题" : "\(store.wrongQuestionIDs.count) 道错题待复习",
                        icon: "checklist.checked", tint: .green
                    ) { selectedTab = .quiz }

                    DashboardCard(
                        title: "5. 趣味游戏乐园",
                        subtitle: "单词消消乐、句子拼装大师、听力闪电战",
                        progress: "最高配对 \(store.stats.bestMatchScore) 分",
                        icon: "gamecontroller.fill", tint: .orange
                    ) { selectedTab = .games }

                    DashboardCard(
                        title: "6. AI 口语私教",
                        subtitle: "情景自由对话、中文纠错建议与语音输入",
                        progress: store.aiConfig.isConfigured ? "已连接 AI" : "需在设置填 Key",
                        icon: "sparkles.bubble.fill", tint: .pink
                    ) { selectedTab = .aiTutor }
                }
            }
            .padding(28)
        }
    }
}

private struct DashboardCard: View {
    let title: String
    let subtitle: String
    let progress: String
    let icon: String
    let tint: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundStyle(tint)
                        .frame(width: 38, height: 38)
                        .background(tint.opacity(0.14), in: RoundedRectangle(cornerRadius: 10))
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                Spacer(minLength: 4)
                Text(progress)
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(tint)
            }
            .padding(18)
            .frame(maxWidth: .infinity, minHeight: 155, alignment: .topLeading)
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
        }
        .buttonStyle(.plain)
    }
}
