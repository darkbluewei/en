import SwiftUI
import AppKit

@main
struct SpeakFlowApp: App {
    @StateObject private var store = DataStore()
    @StateObject private var speech = SpeechService()

    init() {
        NSApplication.shared.setActivationPolicy(.regular)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
                .environmentObject(speech)
                .frame(minWidth: 1020, minHeight: 680)
                .onAppear {
                    NSApplication.shared.activate(ignoringOtherApps: true)
                }
        }
        .windowStyle(.automatic)
        .defaultSize(width: 1180, height: 780)
        .commands {
            SidebarCommands()
        }
    }
}
