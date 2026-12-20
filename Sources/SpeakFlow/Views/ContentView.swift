import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    private var selectionBinding: Binding<AppTab?> {
        Binding(
            get: { store.activeTab },
            set: { if let v = $0 { store.activeTab = v } }
        )
    }

    var body: some View {
        NavigationSplitView {
            List(selection: selectionBinding) {
                Section("系统学习") {
                    navLink(.dashboard)
                    navLink(.foundation, badge: "\(store.stats.completedFoundationIDs.count)/\(store.foundationTopics.count)")
                    navLink(.grammar, badge: "\(store.stats.completedGrammarIDs.count)/\(store.grammarLessons.count)")
                    navLink(.scenarios, badge: "\(store.stats.completedScenarioIDs.count)/\(store.scenarioDialogues.count)")
                }
                Section("训练巩固") {
                    navLink(.wordBank, badge: "\(store.words.count)")
                    navLink(.study, badge: store.dueWords.isEmpty ? nil : "\(store.dueWords.count)")
                    navLink(.quiz, badge: store.wrongQuestionIDs.isEmpty ? nil : "错\(store.wrongQuestionIDs.count)")
                    navLink(.shadowing)
                }
                Section("趣味互动") {
                    navLink(.games)
                    navLink(.aiTutor)
                }
                Section("数据与偏好") {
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
                    switch store.activeTab {
                    case .dashboard: DashboardView(selectedTab: selectionBinding)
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
            .navigationTitle(store.activeTab.rawValue)
            .navigationSubtitle("全模块与 \(store.words.count) 词库实时互通 · 点击任意英文即可朗读")
            .toolbar {
                ToolbarItemGroup(placement: .primaryAction) {
                    if speech.isSpeaking {
                        Button { speech.stopSpeaking() } label: {
                            Label("停止朗读", systemImage: "stop.circle.fill").foregroundStyle(Color.red)
                        }
                    }
                    StatusGlassPill(icon: "flame.fill", value: "\(store.stats.streakDays)天", tint: .red)
                    StatusGlassPill(icon: "star.fill", value: "Lv.\(store.stats.level) · \(store.stats.xp)XP", tint: .orange)
                    Menu {
                        Button("美式英语 (en-US)") { store.aiConfig.preferredAccent = "en-US" }
                        Button("英式英语 (en-GB)") { store.aiConfig.preferredAccent = "en-GB" }
                        Divider()
                        Button("正常语速 (0.46)") { store.aiConfig.speechRate = 0.46 }
                        Button("慢速跟读 (0.34)") { store.aiConfig.speechRate = 0.34 }
                    } label: {
                        Label(store.aiConfig.preferredAccent == "en-GB" ? "英音" : "美音", systemImage: "speaker.wave.2.fill")
                    }
                }
            }
        }
        .navigationSplitViewStyle(.balanced)
    }

    @ViewBuilder
    private func navLink(_ tab: AppTab, badge: String? = nil) -> some View {
        NavigationLink(value: tab) {
            SidebarMenuRow(tab: tab, isSelected: store.activeTab == tab, badge: badge)
        }
        .listRowInsets(EdgeInsets(top: 1, leading: 4, bottom: 1, trailing: 4))
    }
}
