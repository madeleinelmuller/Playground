//
//  Extensions.swift
//  AIImagePlayground
//

import AppKit
import CoreML
import CoreImage
import Accelerate

extension NSImage {
    func toPixelBuffer(width: Int = 512, height: Int = 512) throws -> CVPixelBuffer {
        guard let cgImage = self.cgImage(forProposedRect: nil, context: nil, hints: nil) else {
            throw NSError(domain: "NSImage", code: 1, userInfo: [
                NSLocalizedDescriptionKey: "Could not create CGImage"
            ])
        }
        
        let attrs = [
            kCVPixelBufferCGImageCompatibilityKey: kCFBooleanTrue,
            kCVPixelBufferCGBitmapContextCompatibilityKey: kCFBooleanTrue,
            kCVPixelBufferMetalCompatibilityKey: kCFBooleanTrue
        ] as CFDictionary
        
        var pixelBuffer: CVPixelBuffer?
        let status = CVPixelBufferCreate(
            kCFAllocatorDefault,
            width,
            height,
            kCVPixelFormatType_32BGRA,
            attrs,
            &pixelBuffer
        )
        
        guard status == kCVReturnSuccess, let buffer = pixelBuffer else {
            throw NSError(domain: "NSImage", code: 2, userInfo: [
                NSLocalizedDescriptionKey: "Could not create pixel buffer"
            ])
        }
        
        CVPixelBufferLockBaseAddress(buffer, [])
        defer { CVPixelBufferUnlockBaseAddress(buffer, []) }
        
        guard let context = CGContext(
            data: CVPixelBufferGetBaseAddress(buffer),
            width: width,
            height: height,
            bitsPerComponent: 8,
            bytesPerRow: CVPixelBufferGetBytesPerRow(buffer),
            space: CGColorSpaceCreateDeviceRGB(),
            bitmapInfo: CGImageAlphaInfo.noneSkipFirst.rawValue
        ) else {
            throw NSError(domain: "NSImage", code: 3, userInfo: [
                NSLocalizedDescriptionKey: "Could not create graphics context"
            ])
        }
        
        context.interpolationQuality = .high
        context.draw(cgImage, in: CGRect(x: 0, y: 0, width: width, height: height))
        
        return buffer
    }
    
    convenience init(pixelBuffer: CVPixelBuffer) {
        let ciImage = CIImage(cvPixelBuffer: pixelBuffer)
        let context = CIContext(options: [.useSoftwareRenderer: false])
        
        guard let cgImage = context.createCGImage(ciImage, from: ciImage.extent) else {
            self.init()
            return
        }
        
        let size = NSSize(width: cgImage.width, height: cgImage.height)
        self.init(cgImage: cgImage, size: size)
    }
    
    convenience init(multiArray: MLMultiArray) throws {
        // Convert MLMultiArray to CGImage
        let width = multiArray.shape[2].intValue
        let height = multiArray.shape[1].intValue
        let channels = multiArray.shape[0].intValue
        
        guard channels == 3 || channels == 4 else {
            throw NSError(domain: "NSImage", code: 4, userInfo: [
                NSLocalizedDescriptionKey: "Unsupported number of channels: \(channels)"
            ])
        }
        
        var pixelBuffer: CVPixelBuffer?
        let attrs = [
            kCVPixelBufferCGImageCompatibilityKey: kCFBooleanTrue,
            kCVPixelBufferCGBitmapContextCompatibilityKey: kCFBooleanTrue,
            kCVPixelBufferMetalCompatibilityKey: kCFBooleanTrue
        ] as CFDictionary
        
        CVPixelBufferCreate(
            kCFAllocatorDefault,
            width,
            height,
            kCVPixelFormatType_32BGRA,
            attrs,
            &pixelBuffer
        )
        
        guard let buffer = pixelBuffer else {
            self.init()
            return
        }
        
        CVPixelBufferLockBaseAddress(buffer, [])
        defer { CVPixelBufferUnlockBaseAddress(buffer, []) }
        
        guard let baseAddress = CVPixelBufferGetBaseAddress(buffer) else {
            self.init()
            return
        }
        
        let bytesPerRow = CVPixelBufferGetBytesPerRow(buffer)
        let pixels = baseAddress.assumingMemoryBound(to: UInt8.self)
        
        // Copy data from MLMultiArray to pixel buffer
        for y in 0..<height {
            for x in 0..<width {
                let offset = y * bytesPerRow + x * 4
                
                // Get values from MLMultiArray (assuming normalized 0-1 or -1 to 1)
                let rIndex = [0, y, x] as [NSNumber]
                let gIndex = [1, y, x] as [NSNumber]
                let bIndex = [2, y, x] as [NSNumber]
                
                let r = multiArray[rIndex].floatValue
                let g = multiArray[gIndex].floatValue
                let b = multiArray[bIndex].floatValue
                
                // Convert to 0-255 range
                pixels[offset + 2] = UInt8(max(0, min(255, (r * 127.5 + 127.5))))
                pixels[offset + 1] = UInt8(max(0, min(255, (g * 127.5 + 127.5))))
                pixels[offset] = UInt8(max(0, min(255, (b * 127.5 + 127.5))))
                pixels[offset + 3] = 255
            }
        }
        
        self.init(pixelBuffer: buffer)
    }
}

extension CGImage {
    func resize(to size: CGSize) -> CGImage? {
        let width = Int(size.width)
        let height = Int(size.height)
        
        let context = CGContext(
            data: nil,
            width: width,
            height: height,
            bitsPerComponent: 8,
            bytesPerRow: width * 4,
            space: CGColorSpaceCreateDeviceRGB(),
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        )
        
        context?.interpolationQuality = .high
        context?.draw(self, in: CGRect(x: 0, y: 0, width: width, height: height))
        
        return context?.makeImage()
    }
}
