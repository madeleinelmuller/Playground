//
//  APIViewModel.swift
//  AIImagePlayground
//

import Foundation

@MainActor
class APIViewModel: ObservableObject {
    @Published var isRunning = false
    @Published var port = 8080
    @Published var enableAuth = false
    @Published var apiKey = ""
    
    func toggleServer() async {
        if isRunning {
            await APIService.shared.stopServer()
            isRunning = false
        } else {
            do {
                try await APIService.shared.startServer(port: port)
                isRunning = true
            } catch {
                print("Failed to start server: \(error)")
            }
        }
    }
}
