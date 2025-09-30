//
//  ImageGenerationService.swift
//  AIImagePlayground
//

import Foundation
import CoreML
import CoreImage
import AppKit
import Vision

class ImageGenerationService {
    private let metalAccelerator = MetalAccelerator()
    
    func generateImage(
        using model: MLModel,
        request: GenerationRequest,
        progressHandler: @escaping (Double) -> Void
    ) async throws -> NSImage {
        
        progressHandler(0.1)
        
        // Get model description
        let modelDescription = model.modelDescription
        
        // Prepare input features
        var inputDict: [String: Any] = [:]
        
        // Handle different input types based on model
        for input in modelDescription.inputDescriptionsByName {
            let inputName = input.key
            let inputDescription = input.value
            
            switch inputDescription.type {
            case .string:
                inputDict[inputName] = request.prompt
                
            case .image:
                if let inputImage = request.inputImage {
                    let size = getImageConstraintSize(from: inputDescription)
                    let pixelBuffer = try inputImage.toPixelBuffer(width: Int(size.width), height: Int(size.height))
                    inputDict[inputName] = pixelBuffer
                } else {
                    // Create noise buffer if no input image
                    let size = getImageConstraintSize(from: inputDescription)
                    let pixelBuffer = try createNoisePixelBuffer(size: size, seed: request.seed)
                    inputDict[inputName] = pixelBuffer
                }
                
            case .int64:
                inputDict[inputName] = Int64(request.seed)
                
            case .double:
                inputDict[inputName] = request.guidanceScale
                
            default:
                break
            }
        }
        
        progressHandler(0.3)
        
        // Create feature provider
        let features = try MLDictionaryFeatureProvider(dictionary: inputDict)
        
        progressHandler(0.5)
        
        // Perform prediction
        let output = try await model.prediction(from: features)
        
        progressHandler(0.8)
        
        // Extract output image
        let outputImage = try extractImage(from: output, modelDescription: modelDescription)
        
        progressHandler(1.0)
        
        return outputImage
    }
    
    private func extractImage(from output: MLFeatureProvider, modelDescription: MLModelDescription) throws -> NSImage {
        // Find image output
        for outputName in modelDescription.outputDescriptionsByName.keys {
            if let feature = output.featureValue(for: outputName) {
                if let pixelBuffer = feature.imageBufferValue {
                    return NSImage(pixelBuffer: pixelBuffer)
                } else if let multiArray = feature.multiArrayValue {
                    return try NSImage(multiArray: multiArray)
                }
            }
        }
        
        throw NSError(domain: "ImageGenerationService", code: 1, userInfo: [
            NSLocalizedDescriptionKey: "Could not extract image from model output"
        ])
    }
    
    private func getImageConstraintSize(from description: MLFeatureDescription) -> CGSize {
        if case .image(let constraint) = description.type {
            switch constraint {
            case .enumerated(_, let defaultSize):
                if let size = defaultSize {
                    return CGSize(width: size.pixelsWide, height: size.pixelsHigh)
                }
            case .unspecified:
                return CGSize(width: 512, height: 512)
            @unknown default:
                return CGSize(width: 512, height: 512)
            }
        }
        return CGSize(width: 512, height: 512)
    }
    
    private func createNoisePixelBuffer(size: CGSize, seed: Int) throws -> CVPixelBuffer {
        var pixelBuffer: CVPixelBuffer?
        let attributes: [String: Any] = [
            kCVPixelBufferCGImageCompatibilityKey as String: true,
            kCVPixelBufferCGBitmapContextCompatibilityKey as String: true,
            kCVPixelBufferMetalCompatibilityKey as String: true
        ]
        
        let status = CVPixelBufferCreate(
            kCFAllocatorDefault,
            Int(size.width),
            Int(size.height),
            kCVPixelFormatType_32BGRA,
            attributes as CFDictionary,
            &pixelBuffer
        )
        
        guard status == kCVReturnSuccess, let buffer = pixelBuffer else {
            throw NSError(domain: "ImageGenerationService", code: 2, userInfo: [
                NSLocalizedDescriptionKey: "Could not create pixel buffer"
            ])
        }
        
        // Fill with random noise
        CVPixelBufferLockBaseAddress(buffer, [])
        defer { CVPixelBufferUnlockBaseAddress(buffer, []) }
        
        guard let baseAddress = CVPixelBufferGetBaseAddress(buffer) else {
            throw NSError(domain: "ImageGenerationService", code: 3, userInfo: [
                NSLocalizedDescriptionKey: "Could not access pixel buffer"
            ])
        }
        
        let bytesPerRow = CVPixelBufferGetBytesPerRow(buffer)
        let bufferHeight = CVPixelBufferGetHeight(buffer)
        
        var rng = SeededRandomNumberGenerator(seed: UInt64(seed))
        let pixels = baseAddress.assumingMemoryBound(to: UInt8.self)
        
        for row in 0..<bufferHeight {
            for col in 0..<Int(size.width) {
                let offset = row * bytesPerRow + col * 4
                pixels[offset] = UInt8.random(in: 0...255, using: &rng)     // B
                pixels[offset + 1] = UInt8.random(in: 0...255, using: &rng) // G
                pixels[offset + 2] = UInt8.random(in: 0...255, using: &rng) // R
                pixels[offset + 3] = 255                                     // A
            }
        }
        
        return buffer
    }
}

struct SeededRandomNumberGenerator: RandomNumberGenerator {
    private var state: UInt64
    
    init(seed: UInt64) {
        state = seed
    }
    
    mutating func next() -> UInt64 {
        state = state &* 6364136223846793005 &+ 1442695040888963407
        return state
    }
}
