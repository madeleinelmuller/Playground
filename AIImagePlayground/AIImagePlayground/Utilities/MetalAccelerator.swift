//
//  MetalAccelerator.swift
//  AIImagePlayground
//

import Metal
import MetalPerformanceShaders
import CoreImage

class MetalAccelerator {
    private let device: MTLDevice?
    private let commandQueue: MTLCommandQueue?
    private let context: CIContext?
    
    init() {
        self.device = MTLCreateSystemDefaultDevice()
        self.commandQueue = device?.makeCommandQueue()
        
        if let device = device {
            self.context = CIContext(mtlDevice: device, options: [
                .cacheIntermediates: true,
                .useSoftwareRenderer: false,
                .name: "AI Image Playground"
            ])
        } else {
            self.context = nil
        }
    }
    
    var isAvailable: Bool {
        return device != nil && commandQueue != nil
    }
    
    func processImage(_ image: CIImage, with filter: CIFilter) -> CIImage? {
        guard isAvailable else { return nil }
        
        filter.setValue(image, forKey: kCIInputImageKey)
        return filter.outputImage
    }
    
    func createBuffer(length: Int) -> MTLBuffer? {
        return device?.makeBuffer(length: length, options: .storageModeShared)
    }
}
