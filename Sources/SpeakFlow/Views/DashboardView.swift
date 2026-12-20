import SwiftUI

struct DashboardView: View {
    @Binding var selectedTab: AppTab?
    @EnvironmentObject private var store: DataStore
    @State private var detailWord: WordItem? = nil

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Hero panel
                HStack(spacing: 24) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("欢迎回来，开始今天的口语练习")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                        Text("全局任意英文点击即读 · 每个词条含详细解释、用法、场景、例句、近义/反义词。")
                            .font(.body)
                            .foregroundStyle(.secondary)

                        HStack(spacing: 10) {
                            Label("Lv.\(store.stats.level)", systemImage: "star.circle.fill")
                                .font(.caption.weight(.semibold)).foregroundStyle(Color.orange)
                                .padding(.horizontal, 10).padding(.vertical, 5)
                                .sfGlassCapsule(tint: .orange.opacity(0.18))
                            Label("连续 \(store.stats.streakDays) 天", systemImage: "flame.fill")
                                .font(.caption.weight(.semibold)).foregroundStyle(Color.red)
                                .padding(.horizontal, 10).padding(.vertical, 5)
                                .sfGlassCapsule(tint: .red.opacity(0.16))
                            Label("正确率 \(store.stats.quizAccuracy)%", systemImage: "checkmark.circle.fill")
                                .font(.caption.weight(.semibold)).foregroundStyle(Color.green)
                                .padding(.horizontal, 10).padding(.vertical, 5)
                                .sfGlassCapsule(tint: .green.opacity(0.16))
                        }
                    }
                    Spacer()
                    VStack(alignment: .trailing, spacing: 8) {
                        Text("\(store.stats.xp) XP")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundStyle(Color.accentColor)
                        ProgressView(value: Double(store.stats.xpIntoCurrentLevel), total: 100).frame(width: 170)
                        Text("距下一级还差 \(100 - store.stats.xpIntoCurrentLevel) XP")
                            .font(.caption).foregroundStyle(.secondary)
                    }
                }
                .padding(24)
                .sfHoverCard(cornerRadius: 20, tint: .accentColor)

                // Daily Featured Word
                if let daily = store.dailyWord {
                    HStack(alignment: .center, spacing: 20) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("今日精讲词条")
                                .font(.caption.bold())
                                .foregroundStyle(Color.accentColor)
                            SpeakableText(text: daily.word, font: .title.bold())
                            Text("\(daily.phoneticUS) · \(daily.meaning)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            if let ex = daily.examples.first {
                                SpeakableText(text: ex.english, font: .callout, color: .secondary)
                            }
                        }
                        Spacer()
                        Button {
                            detailWord = daily
                        } label: {
                            Label("查看完整详解", systemImage: "book.pages.fill")
                        }
                        .sfGlassButton(prominent: true)
                    }
                    .padding(20)
                    .sfHoverCard(cornerRadius: 18, tint: .purple)
                }

                Text("完整学习路径")
                    .font(.title3.bold())

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                    DashCard(title: "1. 基础课堂", subtitle: "基数词、序数词、星期、月份四季、时间与救场句", progress: "\(store.stats.completedFoundationIDs.count)/\(store.foundationTopics.count) 已学", icon: "textformat.123", tint: .blue) { selectedTab = .foundation }
                    DashCard(title: "2. 语法与用法", subtitle: "8 节核心课：be动词、三单、进行/过去时、介词与冠词", progress: "\(store.stats.completedGrammarIDs.count)/\(store.grammarLessons.count) 课完成", icon: "text.book.closed.fill", tint: .indigo) { selectedTab = .grammar }
                    DashCard(title: "3. 场景对话", subtitle: "6 套生活/职场剧本，逐句点读与麦克风跟读评分", progress: "\(store.stats.completedScenarioIDs.count)/\(store.scenarioDialogues.count) 场景", icon: "person.2.wave.2.fill", tint: .teal) { selectedTab = .scenarios }
                    DashCard(title: "4. 词典级词库", subtitle: "分栏详解：用法、场景、多例句、近义与反义表达", progress: "共 \(store.words.count) 个精编词条", icon: "books.vertical.fill", tint: .purple) { selectedTab = .wordBank }
                    DashCard(title: "5. 综合练习中心", subtitle: "选择题 / 填空题 / 判断题 / 自动打分与错题本", progress: store.wrongQuestionIDs.isEmpty ? "无积压错题" : "\(store.wrongQuestionIDs.count) 道错题待练", icon: "checklist.checked", tint: .green) { selectedTab = .quiz }
                    DashCard(title: "6. 趣味游戏乐园", subtitle: "单词配对消消乐、句子拼装大师、听力闪电战", progress: "最高配对 \(store.stats.bestMatchScore) 分", icon: "gamecontroller.fill", tint: .orange) { selectedTab = .games }
                }
            }
            .padding(26)
        }
        .scrollContentBackground(.hidden)
        .sheet(item: $detailWord) { w in
            VStack(spacing: 0) {
                HStack {
                    Text("词条详解").font(.headline)
                    Spacer()
                    Button("关闭") { detailWord = nil }.sfGlassButton(prominent: false)
                }
                .padding()
                Divider()
                WordDetailView(word: w)
            }
            .frame(minWidth: 680, minHeight: 580)
        }
    }
}

private struct DashCard: View {
    let title: String; let subtitle: String; let progress: String; let icon: String; let tint: Color; let action: () -> Void
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: icon).font(.title2).foregroundStyle(tint)
                        .frame(width: 40, height: 40)
                        .background(tint.opacity(0.14), in: RoundedRectangle(cornerRadius: 11, style: .continuous))
                    Spacer()
                    Image(systemName: "arrow.up.right").font(.caption.weight(.semibold)).foregroundStyle(.secondary)
                }
                Text(title).font(.headline).foregroundStyle(.primary)
                Text(subtitle).font(.caption).foregroundStyle(.secondary).lineLimit(2).multilineTextAlignment(.leading)
                Spacer(minLength: 4)
                Text(progress).font(.caption2.weight(.semibold)).foregroundStyle(tint)
            }
            .padding(18).frame(maxWidth: .infinity, minHeight: 158, alignment: .topLeading)
            .sfHoverCard(cornerRadius: 16, tint: tint)
        }
        .buttonStyle(.plain)
    }
}
