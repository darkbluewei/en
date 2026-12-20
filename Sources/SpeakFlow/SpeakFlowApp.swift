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
                .frame(minWidth: 1040, minHeight: 700)
                .onAppear {
                    NSApplication.shared.activate(ignoringOtherApps: true)
                }
        }
        .windowStyle(.automatic)
        .windowToolbarStyle(.unified(showsTitle: true))
        .defaultSize(width: 1200, height: 800)
        .commands {
            SidebarCommands()
        }
    }
}
