//
//  ImageModel.swift
//  AIImagePlayground
//

import Foundation
import CoreML
import AppKit

struct ImageModel: Identifiable, Codable {
    let id: UUID
    var name: String
    var url: URL
    var dateAdded: Date
    var modelType: ModelType
    var inputSize: CGSize
    var outputSize: CGSize
    
    enum ModelType: String, Codable {
        case styleTransfer = "Style Transfer"
        case textToImage = "Text to Image"
        case imageToImage = "Image to Image"
        case upscaling = "Upscaling"
        case custom = "Custom"
    }
    
    init(id: UUID = UUID(), name: String, url: URL, modelType: ModelType = .custom) {
        self.id = id
        self.name = name
        self.url = url
        self.dateAdded = Date()
        self.modelType = modelType
        self.inputSize = CGSize(width: 512, height: 512)
        self.outputSize = CGSize(width: 512, height: 512)
    }
}
