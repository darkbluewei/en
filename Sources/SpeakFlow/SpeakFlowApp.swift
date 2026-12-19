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
                .frame(minWidth: 960, minHeight: 640)
                .onAppear {
                    NSApplication.shared.activate(ignoringOtherApps: true)
                }
        }
        .windowStyle(.automatic)
        .defaultSize(width: 1120, height: 740)
        .commands {
            SidebarCommands()
        }
    }
}
