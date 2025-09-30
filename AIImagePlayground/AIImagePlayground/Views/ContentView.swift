//
//  ContentView.swift
//  AIImagePlayground
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab: Tab = .playground
    @EnvironmentObject var modelManager: CoreMLModelManager
    
    enum Tab {
        case playground
        case api
    }
    
    var body: some View {
        NavigationSplitView {
            // Sidebar
            VStack(alignment: .leading, spacing: 0) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("AI Image Playground")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("CoreML • Metal • Neural Engine")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding()
                
                Divider()
                
                // Navigation
                List(selection: $selectedTab) {
                    Section("Mode") {
                        Label("Playground", systemImage: "wand.and.stars")
                            .tag(Tab.playground)
                        
                        Label("API Server", systemImage: "network")
                            .tag(Tab.api)
                    }
                    
                    Section("Models") {
                        ModelSelectorView()
                    }
                }
                .listStyle(.sidebar)
                
                Divider()
                
                // Footer
                HStack {
                    Button(action: { modelManager.importModel() }) {
                        Label("Import Model", systemImage: "plus.circle.fill")
                    }
                    .buttonStyle(.borderless)
                    
                    Spacer()
                }
                .padding()
            }
            .frame(minWidth: 250, idealWidth: 280)
            
        } detail: {
            // Main content
            Group {
                switch selectedTab {
                case .playground:
                    PlaygroundView()
                case .api:
                    APIView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .navigationSplitViewStyle(.balanced)
    }
}
