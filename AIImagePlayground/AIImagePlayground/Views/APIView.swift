//
//  APIView.swift
//  AIImagePlayground
//

import SwiftUI

struct APIView: View {
    @StateObject private var viewModel = APIViewModel()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("API Server")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("Expose your models via REST API")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                Divider()
                
                // Server Status
                HStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Server Status")
                            .font(.headline)
                        
                        HStack(spacing: 8) {
                            Circle()
                                .fill(viewModel.isRunning ? Color.green : Color.gray)
                                .frame(width: 12, height: 12)
                            
                            Text(viewModel.isRunning ? "Running" : "Stopped")
                                .font(.subheadline)
                            
                            if viewModel.isRunning {
                                Text("on port \(viewModel.port)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        Task {
                            await viewModel.toggleServer()
                        }
                    }) {
                        Text(viewModel.isRunning ? "Stop Server" : "Start Server")
                            .frame(minWidth: 120)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(viewModel.isRunning ? .red : .green)
                }
                .padding()
                .background(Color(nsColor: .controlBackgroundColor))
                .cornerRadius(12)
                
                // Configuration
                if !viewModel.isRunning {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Configuration")
                            .font(.headline)
                        
                        HStack {
                            Text("Port")
                            TextField("Port", value: $viewModel.port, format: .number)
                                .textFieldStyle(.roundedBorder)
                                .frame(width: 100)
                        }
                        
                        Toggle("Enable Authentication", isOn: $viewModel.enableAuth)
                        
                        if viewModel.enableAuth {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("API Key")
                                    .font(.caption)
                                TextField("Enter API key", text: $viewModel.apiKey)
                                    .textFieldStyle(.roundedBorder)
                            }
                        }
                    }
                    .padding()
                    .background(Color(nsColor: .controlBackgroundColor))
                    .cornerRadius(12)
                }
                
                // Endpoints Documentation
                VStack(alignment: .leading, spacing: 16) {
                    Text("API Endpoints")
                        .font(.headline)
                    
                    VStack(spacing: 12) {
                        EndpointRow(
                            method: "POST",
                            path: "/generate",
                            description: "Generate an image from a prompt"
                        )
                        
                        EndpointRow(
                            method: "GET",
                            path: "/models",
                            description: "List all available models"
                        )
                        
                        EndpointRow(
                            method: "GET",
                            path: "/health",
                            description: "Check server health status"
                        )
                    }
                }
                .padding()
                .background(Color(nsColor: .controlBackgroundColor))
                .cornerRadius(12)
                
                // Example Usage
                VStack(alignment: .leading, spacing: 12) {
                    Text("Example cURL Request")
                        .font(.headline)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        Text(exampleCURL)
                            .font(.system(.caption, design: .monospaced))
                            .padding()
                            .background(Color(nsColor: .textBackgroundColor))
                            .cornerRadius(8)
                    }
                    
                    Button(action: {
                        copyToClipboard(exampleCURL)
                    }) {
                        Label("Copy", systemImage: "doc.on.doc")
                    }
                    .buttonStyle(.borderless)
                }
                .padding()
                .background(Color(nsColor: .controlBackgroundColor))
                .cornerRadius(12)
                
                Spacer()
            }
            .padding()
        }
    }
    
    private var exampleCURL: String {
        """
        curl -X POST http://localhost:\(viewModel.port)/generate \\
          -H "Content-Type: application/json" \\
          -d '{
            "prompt": "A beautiful sunset over mountains",
            "steps": 20,
            "guidance_scale": 7.5,
            "seed": 42
          }'
        """
    }
    
    private func copyToClipboard(_ text: String) {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(text, forType: .string)
    }
}

struct EndpointRow: View {
    let method: String
    let path: String
    let description: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Text(method)
                .font(.system(.caption, design: .monospaced))
                .fontWeight(.bold)
                .foregroundColor(.white)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(methodColor)
                .cornerRadius(4)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(path)
                    .font(.system(.body, design: .monospaced))
                    .fontWeight(.semibold)
                
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
    }
    
    private var methodColor: Color {
        switch method {
        case "GET": return .blue
        case "POST": return .green
        case "PUT": return .orange
        case "DELETE": return .red
        default: return .gray
        }
    }
}
