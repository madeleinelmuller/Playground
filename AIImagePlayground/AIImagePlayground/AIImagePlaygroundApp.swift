//
//  AIImagePlaygroundApp.swift
//  AIImagePlayground
//

import SwiftUI

@main
struct AIImagePlaygroundApp: App {
    @StateObject private var modelManager = CoreMLModelManager.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(modelManager)
                .frame(minWidth: 1200, minHeight: 800)
        }
        .commands {
            CommandGroup(replacing: .newItem) {
                Button("Import Model...") {
                    modelManager.importModel()
                }
                .keyboardShortcut("i", modifiers: [.command])
            }
        }
        
        Settings {
            SettingsView()
        }
    }
}
