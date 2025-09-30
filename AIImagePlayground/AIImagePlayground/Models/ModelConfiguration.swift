//
//  ModelConfiguration.swift
//  AIImagePlayground
//

import Foundation
import CoreML

struct ModelConfiguration {
    var computeUnits: MLComputeUnits
    var useNeuralEngine: Bool
    var useGPU: Bool
    var useCPU: Bool
    
    init(
        computeUnits: MLComputeUnits = .all,
        useNeuralEngine: Bool = true,
        useGPU: Bool = true,
        useCPU: Bool = true
    ) {
        self.computeUnits = computeUnits
        self.useNeuralEngine = useNeuralEngine
        self.useGPU = useGPU
        self.useCPU = useCPU
    }
    
    func toMLModelConfiguration() -> MLModelConfiguration {
        let config = MLModelConfiguration()
        config.computeUnits = computeUnits
        config.allowLowPrecisionAccumulationOnGPU = true
        return config
    }
}
