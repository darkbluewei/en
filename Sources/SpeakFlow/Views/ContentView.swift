import SwiftUI

struct ContentView: View {
    @State private var selectedTab: AppTab? = .study
    @EnvironmentObject private var store: DataStore

    var body: some View {
        NavigationSplitView {
            List(AppTab.allCases, selection: $selectedTab) { tab in
                NavigationLink(value: tab) {
                    Label {
                        HStack {
                            Text(tab.rawValue)
                            Spacer()
                            if tab == .study && !store.dueWords.isEmpty {
                                Text("\(store.dueWords.count)")
                                    .font(.caption2.weight(.semibold))
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background(Color.accentColor.opacity(0.18), in: Capsule())
                                    .foregroundStyle(Color.accentColor)
                            }
                        }
                    } icon: {
                        Image(systemName: tab.icon)
                    }
                }
            }
            .navigationTitle("SpeakFlow")
            .listStyle(.sidebar)
            .frame(minWidth: 190)
        } detail: {
            switch selectedTab ?? .study {
            case .study:
                StudyView()
            case .shadowing:
                ShadowingView()
            case .aiTutor:
                AITutorView()
            case .wordBank:
                WordBankView()
            case .stats:
                StatsView()
            case .settings:
                SettingsView()
            }
        }
    }
}
