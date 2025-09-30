//
//  ModelSelectorView.swift
//  AIImagePlayground
//

import SwiftUI

struct ModelSelectorView: View {
    @EnvironmentObject var modelManager: CoreMLModelManager
    
    var body: some View {
        Group {
            if modelManager.availableModels.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "cube.transparent")
                        .font(.system(size: 40))
                        .foregroundColor(.secondary)
                    
                    Text("No Models")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    Text("Import a CoreML model to get started")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding()
            } else {
                ForEach(modelManager.availableModels) { model in
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(model.name)
                                .font(.body)
                            
                            Text(model.modelType.rawValue)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        if modelManager.selectedModel?.id == model.id {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.accentColor)
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        modelManager.selectedModel = model
                    }
                    .contextMenu {
                        Button(role: .destructive) {
                            modelManager.removeModel(model)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
            }
        }
    }
}
