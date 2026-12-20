import SwiftUI

struct ContentView: View {
    @State private var selectedTab: AppTab? = .dashboard
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    private var activeTab: AppTab { selectedTab ?? .dashboard }

    var body: some View {
        NavigationSplitView {
            List(selection: $selectedTab) {
                Section("系统学习") {
                    navLink(.dashboard)
                    navLink(.foundation, badge: "\(store.stats.completedFoundationIDs.count)/\(FoundationData.topics.count)")
                    navLink(.grammar, badge: "\(store.stats.completedGrammarIDs.count)/\(GrammarData.lessons.count)")
                    navLink(.scenarios, badge: "\(store.stats.completedScenarioIDs.count)/\(ScenarioData.dialogues.count)")
                }

                Section("训练巩固") {
                    navLink(.quiz, badge: store.wrongQuestionIDs.isEmpty ? nil : "错\(store.wrongQuestionIDs.count)")
                    navLink(.study, badge: store.dueWords.isEmpty ? nil : "\(store.dueWords.count)")
                    navLink(.shadowing)
                }

                Section("趣味互动") {
                    navLink(.games)
                    navLink(.aiTutor)
                }

                Section("管理与统计") {
                    navLink(.wordBank)
                    navLink(.stats)
                    navLink(.settings)
                }
            }
            .listStyle(.sidebar)
            .navigationTitle("SpeakFlow")
            .navigationSplitViewColumnWidth(min: 215, ideal: 235, max: 270)
        } detail: {
            ZStack {
                AmbientCanvasBackground()

                Group {
                    switch activeTab {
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
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .navigationTitle(activeTab.rawValue)
            .navigationSubtitle("初学者英语口语学院 · macOS 原生")
            .toolbar {
                ToolbarItemGroup(placement: .primaryAction) {
                    StatusGlassPill(icon: "flame.fill", value: "\(store.stats.streakDays)天", tint: .red)
                    StatusGlassPill(icon: "star.fill", value: "Lv.\(store.stats.level) · \(store.stats.xp)XP", tint: .orange)

                    Menu {
                        Button("美式英语 (en-US)") { store.aiConfig.preferredAccent = "en-US" }
                        Button("英式英语 (en-GB)") { store.aiConfig.preferredAccent = "en-GB" }
                    } label: {
                        Label(store.aiConfig.preferredAccent == "en-GB" ? "英音" : "美音", systemImage: "speaker.wave.2.fill")
                    }
                    .help("切换默认朗读口音")
                }
            }
        }
        .navigationSplitViewStyle(.balanced)
    }

    @ViewBuilder
    private func navLink(_ tab: AppTab, badge: String? = nil) -> some View {
        NavigationLink(value: tab) {
            SidebarMenuRow(tab: tab, isSelected: activeTab == tab, badge: badge)
        }
        .listRowInsets(EdgeInsets(top: 1, leading: 4, bottom: 1, trailing: 4))
    }
}
