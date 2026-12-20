import SwiftUI

struct ContentView: View {
    @State private var selectedTab: AppTab? = .dashboard
    @EnvironmentObject private var store: DataStore

    var body: some View {
        NavigationSplitView {
            List(selection: $selectedTab) {
                Section("系统学习") {
                    navRow(.dashboard)
                    navRow(.foundation, badge: "\(store.stats.completedFoundationIDs.count)/\(FoundationData.topics.count)")
                    navRow(.grammar, badge: "\(store.stats.completedGrammarIDs.count)/\(GrammarData.lessons.count)")
                    navRow(.scenarios, badge: "\(store.stats.completedScenarioIDs.count)/\(ScenarioData.dialogues.count)")
                }

                Section("训练巩固") {
                    navRow(.quiz, badge: store.wrongQuestionIDs.isEmpty ? nil : "错\(store.wrongQuestionIDs.count)")
                    navRow(.study, badge: store.dueWords.isEmpty ? nil : "\(store.dueWords.count)")
                    navRow(.shadowing)
                }

                Section("趣味互动") {
                    navRow(.games)
                    navRow(.aiTutor)
                }

                Section("管理与统计") {
                    navRow(.wordBank)
                    navRow(.stats)
                    navRow(.settings)
                }
            }
            .navigationTitle("SpeakFlow")
            .listStyle(.sidebar)
            .frame(minWidth: 210)
        } detail: {
            switch selectedTab ?? .dashboard {
            case .dashboard: DashboardView(selectedTab: $selectedTab)
            case .foundation: FoundationView()
            case .grammar: GrammarView()
            case .scenarios: ScenarioView()
            case .quiz: QuizCenterView()
            case .study: StudyView()
            case .shadowing: ShadowingView()
            case .games: GamesHubView()
            case .aiTutor: AITutorView()
            case .wordBank: WordBankView()
            case .stats: StatsView()
            case .settings: SettingsView()
            }
        }
    }

    @ViewBuilder
    private func navRow(_ tab: AppTab, badge: String? = nil) -> some View {
        NavigationLink(value: tab) {
            Label {
                HStack {
                    Text(tab.rawValue)
                    Spacer()
                    if let badge = badge {
                        Text(badge)
                            .font(.caption2.weight(.semibold))
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.accentColor.opacity(0.15), in: Capsule())
                            .foregroundStyle(Color.accentColor)
                    }
                }
            } icon: {
                Image(systemName: tab.icon)
            }
        }
    }
}
