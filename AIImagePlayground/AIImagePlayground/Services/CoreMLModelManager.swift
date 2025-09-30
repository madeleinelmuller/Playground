//
//  CoreMLModelManager.swift
//  AIImagePlayground
//

import Foundation
import CoreML
import AppKit
import UniformTypeIdentifiers

@MainActor
class CoreMLModelManager: ObservableObject {
    static let shared = CoreMLModelManager()
    
    @Published var availableModels: [ImageModel] = []
    @Published var selectedModel: ImageModel?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private var loadedMLModels: [UUID: MLModel] = [:]
    private let modelsKey = "SavedModels"
    
    init() {
        loadSavedModels()
    }
    
    func importModel() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = false
        panel.canChooseDirectories = false
        panel.canChooseFiles = true
        panel.allowedContentTypes = [
            UTType(filenameExtension: "mlmodel")!,
            UTType(filenameExtension: "mlmodelc")!,
            UTType(filenameExtension: "mlpackage")!
        ]
        
        panel.begin { [weak self] response in
            guard let self = self, response == .OK, let url = panel.url else { return }
            Task {
                await self.addModel(from: url)
            }
        }
    }
    
    func addModel(from url: URL) async {
        isLoading = true
        errorMessage = nil
        
        do {
            // Copy model to app support directory
            let appSupport = try FileManager.default.url(
                for: .applicationSupportDirectory,
                in: .userDomainMask,
                appropriateFor: nil,
                create: true
            ).appendingPathComponent("AIImagePlayground/Models", isDirectory: true)
            
            try FileManager.default.createDirectory(at: appSupport, withIntermediateDirectories: true)
            
            let fileName = url.lastPathComponent
            let destination = appSupport.appendingPathComponent(fileName)
            
            // Remove existing file if present
            if FileManager.default.fileExists(atPath: destination.path) {
                try FileManager.default.removeItem(at: destination)
            }
            
            try FileManager.default.copyItem(at: url, to: destination)
            
            // Create model entry
            let model = ImageModel(
                name: fileName.replacingOccurrences(of: ".mlmodelc", with: "")
                    .replacingOccurrences(of: ".mlpackage", with: ""),
                url: destination
            )
            
            // Try to load the model to verify it works
            _ = try await loadMLModel(model)
            
            availableModels.append(model)
            if selectedModel == nil {
                selectedModel = model
            }
            
            saveModels()
        } catch {
            errorMessage = "Failed to import model: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    func loadMLModel(_ model: ImageModel) async throws -> MLModel {
        if let cached = loadedMLModels[model.id] {
            return cached
        }
        
        let config = ModelConfiguration().toMLModelConfiguration()
        let mlModel = try await MLModel.load(contentsOf: model.url, configuration: config)
        
        loadedMLModels[model.id] = mlModel
        return mlModel
    }
    
    func removeModel(_ model: ImageModel) {
        availableModels.removeAll { $0.id == model.id }
        loadedMLModels.removeValue(forKey: model.id)
        
        if selectedModel?.id == model.id {
            selectedModel = availableModels.first
        }
        
        try? FileManager.default.removeItem(at: model.url)
        saveModels()
    }
    
    private func saveModels() {
        if let encoded = try? JSONEncoder().encode(availableModels) {
            UserDefaults.standard.set(encoded, forKey: modelsKey)
        }
    }
    
    private func loadSavedModels() {
        guard let data = UserDefaults.standard.data(forKey: modelsKey),
              let models = try? JSONDecoder().decode([ImageModel].self, from: data) else {
            return
        }
        
        // Filter out models whose files no longer exist
        availableModels = models.filter { FileManager.default.fileExists(atPath: $0.url.path) }
        selectedModel = availableModels.first
    }
}
