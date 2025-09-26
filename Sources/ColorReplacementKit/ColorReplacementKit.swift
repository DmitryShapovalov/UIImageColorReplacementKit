//
//  ColorReplacementKit.swift
//  ColorReplacementKit
//
//  Created by Dmytro Shapovalov
//  Copyright © 2025 ColorReplacementKit. All rights reserved.
//

import Foundation
import CoreGraphics

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

/// ColorReplacementKit - A Swift library for intelligent color replacement in images
///
/// This library provides HSV-based color replacement functionality that preserves
/// natural lighting variations, shadows, and highlights in images.
public struct ColorReplacementKit {
  
  private init() {}
  
  // MARK: - Main Color Replacement Interface
  
#if canImport(UIKit)
  /// Replaces a specific color in the image with a new color using HSV color space matching.
  /// This method preserves natural color variations like shadows, highlights, and lighting effects.
  ///
  /// - Parameters:
  ///   - image: The source UIImage to process
  ///   - fromColor: The source color to be replaced in the image
  ///   - toColor: The target color that will replace the source color
  ///   - hueTolerance: Tolerance for hue matching (0.0-1.0). Lower values = more precise hue matching.
  ///                   Default is 0.05, which allows for slight hue variations.
  ///   - saturationTolerance: Tolerance for saturation matching (0.0-1.0). Higher values match more
  ///                          desaturated versions of the color. Default is 0.3.
  ///   - brightnessTolerance: Tolerance for brightness matching (0.0-1.0). Higher values match
  ///                          darker and lighter versions of the color. Default is 0.3.
  ///
  /// - Returns: A new UIImage with the color replaced, or nil if the operation fails
  ///
  /// - Note: This method works best with colors that have sufficient saturation. It automatically
  ///         ignores grayscale pixels to avoid unwanted replacements. The method preserves the
  ///         relative brightness and saturation variations of the original color, creating natural-looking results.
  ///
  /// Example usage:
  /// ```swift
  /// let newImage = ColorReplacementKit.replaceColor(
  ///     in: originalImage,
  ///     fromColor: .blue,
  ///     to: .red,
  ///     hueTolerance: 0.05,
  ///     saturationTolerance: 0.3,
  ///     brightnessTolerance: 0.3
  /// )
  /// ```
  public static func replaceColor(
    in image: UIImage,
    fromColor: UIColor,
    to toColor: UIColor,
    hueTolerance: CGFloat = 0.05,
    saturationTolerance: CGFloat = 0.3,
    brightnessTolerance: CGFloat = 0.3
  ) -> UIImage? {
    guard fromColor != toColor else { return image }
    guard let inputCGImage = image.cgImage else { return nil }
    
    let colorSpace = CGColorSpaceCreateDeviceRGB()
    let width = inputCGImage.width
    let height = inputCGImage.height
    let bytesPerPixel = 4
    let bitsPerComponent = 8
    let bytesPerRow = bytesPerPixel * width
    let bitmapInfo = RGBA32.bitmapInfo
    
    guard let context = CGContext(
      data: nil,
      width: width,
      height: height,
      bitsPerComponent: bitsPerComponent,
      bytesPerRow: bytesPerRow,
      space: colorSpace,
      bitmapInfo: bitmapInfo
    ) else { return nil }
    
    context.draw(inputCGImage, in: CGRect(x: 0, y: 0, width: width, height: height))
    guard let buffer = context.data else { return nil }
    
    let pixelBuffer = buffer.bindMemory(to: RGBA32.self, capacity: width * height)
    let targetHSV = fromColor.hsv
    let replacementHSV = toColor.hsv
    
    for row in 0..<height {
      for column in 0..<width {
        let offset = row * width + column
        let currentPixel = pixelBuffer[offset]
        let currentHSV = currentPixel.hsv
        
        // Check if current pixel matches the target color in HSV space
        if hsvColorsMatch(currentHSV, targetHSV, hueTolerance: hueTolerance, saturationTolerance: saturationTolerance, brightnessTolerance: brightnessTolerance) {
          
          // Calculate the relative brightness and saturation to preserve variations
          let brightnessRatio = targetHSV.brightness > 0 ? currentHSV.brightness / targetHSV.brightness : 1.0
          let saturationRatio = targetHSV.saturation > 0 ? currentHSV.saturation / targetHSV.saturation : 1.0
          
          // Create new HSV with replacement hue but preserved variations
          let newHSV = HSV(
            hue: replacementHSV.hue,
            saturation: min(1.0, max(0.0, replacementHSV.saturation * saturationRatio)),
            brightness: min(1.0, max(0.0, replacementHSV.brightness * brightnessRatio)),
            alpha: currentHSV.alpha
          )
          
          pixelBuffer[offset] = RGBA32(color: newHSV.uiColor)
        }
      }
    }
    
    guard let outputCGImage = context.makeImage() else { return nil }
    return UIImage(cgImage: outputCGImage, scale: image.scale, orientation: image.imageOrientation)
  }
#endif
  
#if canImport(AppKit)
  /// Replaces a specific color in the image with a new color using HSV color space matching.
  /// This method preserves natural color variations like shadows, highlights, and lighting effects.
  ///
  /// - Parameters:
  ///   - image: The source NSImage to process
  ///   - fromColor: The source color to be replaced in the image
  ///   - toColor: The target color that will replace the source color
  ///   - hueTolerance: Tolerance for hue matching (0.0-1.0). Lower values = more precise hue matching.
  ///                   Default is 0.05, which allows for slight hue variations.
  ///   - saturationTolerance: Tolerance for saturation matching (0.0-1.0). Higher values match more
  ///                          desaturated versions of the color. Default is 0.3.
  ///   - brightnessTolerance: Tolerance for brightness matching (0.0-1.0). Higher values match
  ///                          darker and lighter versions of the color. Default is 0.3.
  ///
  /// - Returns: A new NSImage with the color replaced, or nil if the operation fails
  ///
  /// - Note: This method works best with colors that have sufficient saturation. It automatically
  ///         ignores grayscale pixels to avoid unwanted replacements. The method preserves the
  ///         relative brightness and saturation variations of the original color, creating natural-looking results.
  ///
  /// Example usage:
  /// ```swift
  /// let newImage = ColorReplacementKit.replaceColor(
  ///     in: originalImage,
  ///     fromColor: .blue,
  ///     to: .red,
  ///     hueTolerance: 0.05,
  ///     saturationTolerance: 0.3,
  ///     brightnessTolerance: 0.3
  /// )
  /// ```
  public static func replaceColor(
    in image: NSImage,
    fromColor: NSColor,
    to toColor: NSColor,
    hueTolerance: CGFloat = 0.05,
    saturationTolerance: CGFloat = 0.3,
    brightnessTolerance: CGFloat = 0.3
  ) -> NSImage? {
    guard let cgImage = image.cgImage(forProposedRect: nil, context: nil, hints: nil) else { return nil }
    guard fromColor != toColor else { return image }
    
    let colorSpace = CGColorSpaceCreateDeviceRGB()
    let width = cgImage.width
    let height = cgImage.height
    let bytesPerPixel = 4
    let bitsPerComponent = 8
    let bytesPerRow = bytesPerPixel * width
    let bitmapInfo = RGBA32.bitmapInfo
    
    guard let context = CGContext(
      data: nil,
      width: width,
      height: height,
      bitsPerComponent: bitsPerComponent,
      bytesPerRow: bytesPerRow,
      space: colorSpace,
      bitmapInfo: bitmapInfo
    ) else { return nil }
    
    context.draw(cgImage, in: CGRect(x: 0, y: 0, width: width, height: height))
    guard let buffer = context.data else { return nil }
    
    let pixelBuffer = buffer.bindMemory(to: RGBA32.self, capacity: width * height)
    let targetHSV = fromColor.hsv
    let replacementHSV = toColor.hsv
    
    for row in 0..<height {
      for column in 0..<width {
        let offset = row * width + column
        let currentPixel = pixelBuffer[offset]
        let currentHSV = currentPixel.hsv
        
        if hsvColorsMatch(currentHSV, targetHSV, hueTolerance: hueTolerance, saturationTolerance: saturationTolerance, brightnessTolerance: brightnessTolerance) {
          let brightnessRatio = targetHSV.brightness > 0 ? currentHSV.brightness / targetHSV.brightness : 1.0
          let saturationRatio = targetHSV.saturation > 0 ? currentHSV.saturation / targetHSV.saturation : 1.0
          
          let newHSV = HSV(
            hue: replacementHSV.hue,
            saturation: min(1.0, max(0.0, replacementHSV.saturation * saturationRatio)),
            brightness: min(1.0, max(0.0, replacementHSV.brightness * brightnessRatio)),
            alpha: currentHSV.alpha
          )
          
          pixelBuffer[offset] = RGBA32(color: newHSV.nsColor)
        }
      }
    }
    
    guard let outputCGImage = context.makeImage() else { return nil }
    return NSImage(cgImage: outputCGImage, size: image.size)
  }
#endif
  
  // MARK: - Helper Methods
  
  private static func hsvColorsMatch(_ hsv1: HSV, _ hsv2: HSV, hueTolerance: CGFloat, saturationTolerance: CGFloat, brightnessTolerance: CGFloat) -> Bool {
    // Handle hue wrapping (0 and 1 are the same hue)
    let hueDiff = min(abs(hsv1.hue - hsv2.hue), 1.0 - abs(hsv1.hue - hsv2.hue))
    let saturationDiff = abs(hsv1.saturation - hsv2.saturation)
    let brightnessDiff = abs(hsv1.brightness - hsv2.brightness)
    
    // Only match colors with some saturation (ignore grays unless specifically targeting them)
    let hasColor = hsv1.saturation > 0.1 && hsv2.saturation > 0.1
    
    return hasColor &&
    hueDiff <= hueTolerance &&
    saturationDiff <= saturationTolerance &&
    brightnessDiff <= brightnessTolerance
  }
}
