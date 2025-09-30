//
//  GenerationRequest.swift
//  AIImagePlayground
//

import Foundation
import AppKit

struct GenerationRequest {
    var prompt: String
    var inputImage: NSImage?
    var strength: Double
    var seed: Int
    var steps: Int
    var guidanceScale: Double
    
    init(
        prompt: String = "",
        inputImage: NSImage? = nil,
        strength: Double = 0.8,
        seed: Int = -1,
        steps: Int = 20,
        guidanceScale: Double = 7.5
    ) {
        self.prompt = prompt
        self.inputImage = inputImage
        self.strength = strength
        self.seed = seed == -1 ? Int.random(in: 0...Int.max) : seed
        self.steps = steps
        self.guidanceScale = guidanceScale
    }
}
