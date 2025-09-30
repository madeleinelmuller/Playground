//
//  PlaygroundView.swift
//  AIImagePlayground
//

import SwiftUI

struct PlaygroundView: View {
    @StateObject private var viewModel = PlaygroundViewModel()
    @EnvironmentObject var modelManager: CoreMLModelManager
    
    var body: some View {
        HSplitView {
            // Left Panel - Controls
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Header
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Generate Image")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        if let model = modelManager.selectedModel {
                            Text("Using: \(model.name)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Divider()
                    
                    // Prompt
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Prompt")
                            .font(.headline)
                        
                        TextEditor(text: $viewModel.prompt)
                            .frame(height: 100)
                            .font(.body)
                            .padding(4)
                            .background(Color(nsColor: .textBackgroundColor))
                            .cornerRadius(6)
                            .overlay(
                                RoundedRectangle(cornerRadius: 6)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                    }
                    
                    // Input Image (Optional)
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Input Image (Optional)")
                                .font(.headline)
                            
                            Spacer()
                            
                            if viewModel.inputImage != nil {
                                Button("Clear") {
                                    viewModel.inputImage = nil
                                }
                                .buttonStyle(.borderless)
                                .foregroundColor(.red)
                            }
                        }
                        
                        Button(action: { viewModel.selectInputImage() }) {
                            if let image = viewModel.inputImage {
                                Image(nsImage: image)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(height: 100)
                                    .cornerRadius(8)
                            } else {
                                VStack(spacing: 8) {
                                    Image(systemName: "photo.badge.plus")
                                        .font(.largeTitle)
                                        .foregroundColor(.secondary)
                                    Text("Select Image")
                                        .font(.caption)
                                }
                                .frame(maxWidth: .infinity)
                                .frame(height: 100)
                                .background(Color(nsColor: .controlBackgroundColor))
                                .cornerRadius(8)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                    
                    Divider()
                    
                    // Parameters
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Parameters")
                            .font(.headline)
                        
                        // Steps
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text("Steps")
                                Spacer()
                                Text("\(viewModel.steps)")
                                    .foregroundColor(.secondary)
                            }
                            Slider(value: Binding(
                                get: { Double(viewModel.steps) },
                                set: { viewModel.steps = Int($0) }
                            ), in: 1...50, step: 1)
                        }
                        
                        // Guidance Scale
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text("Guidance Scale")
                                Spacer()
                                Text(String(format: "%.1f", viewModel.guidanceScale))
                                    .foregroundColor(.secondary)
                            }
                            Slider(value: $viewModel.guidanceScale, in: 1...20, step: 0.5)
                        }
                        
                        // Strength
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text("Strength")
                                Spacer()
                                Text(String(format: "%.2f", viewModel.strength))
                                    .foregroundColor(.secondary)
                            }
                            Slider(value: $viewModel.strength, in: 0...1, step: 0.05)
                        }
                        
                        // Seed
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text("Seed")
                                Spacer()
                                Button(action: { viewModel.randomizeSeed() }) {
                                    Image(systemName: "arrow.clockwise")
                                }
                                .buttonStyle(.borderless)
                            }
                            TextField("Seed", value: $viewModel.seed, format: .number)
                                .textFieldStyle(.roundedBorder)
                        }
                    }
                    
                    Divider()
                    
                    // Generate Button
                    Button(action: {
                        Task {
                            await viewModel.generate(using: modelManager)
                        }
                    }) {
                        HStack {
                            if viewModel.isGenerating {
                                ProgressView()
                                    .scaleEffect(0.8)
                                    .frame(width: 16, height: 16)
                            } else {
                                Image(systemName: "wand.and.stars")
                            }
                            Text(viewModel.isGenerating ? "Generating..." : "Generate")
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(viewModel.isGenerating || modelManager.selectedModel == nil)
                    .keyboardShortcut("g", modifiers: .command)
                    
                    // Progress
                    if viewModel.isGenerating {
                        ProgressView(value: viewModel.progress)
                            .progressViewStyle(.linear)
                    }
                    
                    // Error Message
                    if let error = viewModel.errorMessage {
                        Text(error)
                            .font(.caption)
                            .foregroundColor(.red)
                            .padding(8)
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(6)
                    }
                }
                .padding()
            }
            .frame(minWidth: 300, idealWidth: 350, maxWidth: 400)
            
            // Right Panel - Generated Image
            GeneratedImageView(image: viewModel.generatedImage)
        }
    }
}
