//
//  PlaygroundViewModel.swift
//  AIImagePlayground
//

import Foundation
import SwiftUI
import AppKit

@MainActor
class PlaygroundViewModel: ObservableObject {
    @Published var prompt: String = ""
    @Published var inputImage: NSImage?
    @Published var generatedImage: NSImage?
    @Published var isGenerating = false
    @Published var progress: Double = 0
    @Published var errorMessage: String?
    
    @Published var steps: Int = 20
    @Published var guidanceScale: Double = 7.5
    @Published var strength: Double = 0.8
    @Published var seed: Int = Int.random(in: 0...Int.max)
    
    private let imageService = ImageGenerationService()
    
    func generate(using modelManager: CoreMLModelManager) async {
        guard let selectedModel = modelManager.selectedModel else {
            errorMessage = "No model selected"
            return
        }
        
        isGenerating = true
        errorMessage = nil
        progress = 0
        
        do {
            let mlModel = try await modelManager.loadMLModel(selectedModel)
            
            let request = GenerationRequest(
                prompt: prompt,
                inputImage: inputImage,
                strength: strength,
                seed: seed,
                steps: steps,
                guidanceScale: guidanceScale
            )
            
            let image = try await imageService.generateImage(
                using: mlModel,
                request: request,
                progressHandler: { [weak self] progress in
                    Task { @MainActor in
                        self?.progress = progress
                    }
                }
            )
            
            generatedImage = image
            
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isGenerating = false
    }
    
    func selectInputImage() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = false
        panel.canChooseFiles = true
        panel.allowedContentTypes = [.png, .jpeg, .heic]
        
        panel.begin { [weak self] response in
            guard response == .OK, let url = panel.url else { return }
            self?.inputImage = NSImage(contentsOf: url)
        }
    }
    
    func randomizeSeed() {
        seed = Int.random(in: 0...Int.max)
    }
}
