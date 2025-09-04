import SwiftUI

@main
struct SilenceCutApp: App {
    @StateObject private var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            MainWindow()
                .environmentObject(appState)
        }
        .windowStyle(DefaultWindowStyle())
        .windowResizability(.contentSize)
        
        Settings {
            AdvancedSettingsView()
                .environmentObject(appState)
        }
    }
}