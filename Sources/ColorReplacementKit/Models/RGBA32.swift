//
//  RGBA32.swift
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

/// Represents a 32-bit RGBA color for efficient pixel manipulation
public struct RGBA32: Equatable {
  private var color: UInt32
  
  /// Red component (0-255)
  public var redComponent: UInt8 {
    UInt8((color >> 24) & 255)
  }
  
  /// Green component (0-255)
  public var greenComponent: UInt8 {
    UInt8((color >> 16) & 255)
  }
  
  /// Blue component (0-255)
  public var blueComponent: UInt8 {
    UInt8((color >> 8) & 255)
  }
  
  /// Alpha component (0-255)
  public var alphaComponent: UInt8 {
    UInt8((color >> 0) & 255)
  }
  
  /// Creates an RGBA32 color from individual components
  /// - Parameters:
  ///   - red: Red component (0-255)
  ///   - green: Green component (0-255)
  ///   - blue: Blue component (0-255)
  ///   - alpha: Alpha component (0-255)
  public init(red: UInt8, green: UInt8, blue: UInt8, alpha: UInt8) {
    color = (UInt32(red) << 24) | (UInt32(green) << 16) | (UInt32(blue) << 8) | (UInt32(alpha) << 0)
  }
  
#if canImport(UIKit)
  /// Creates an RGBA32 color from UIColor
  /// - Parameter color: The UIColor to convert
  public init(color: UIColor) {
    var red: CGFloat = 0
    var green: CGFloat = 0
    var blue: CGFloat = 0
    var alpha: CGFloat = 0
    
    color.getRed(&red, green: &green, blue: &blue, alpha: &alpha)
    
    self.init(
      red: UInt8(red * 255),
      green: UInt8(green * 255),
      blue: UInt8(blue * 255),
      alpha: UInt8(alpha * 255)
    )
  }
#endif
  
#if canImport(AppKit)
  /// Creates an RGBA32 color from NSColor (macOS)
  /// - Parameter color: The NSColor to convert
  public init(color: NSColor) {
    let convertedColor = color.usingColorSpace(.deviceRGB) ?? NSColor.black
    
    self.init(
      red: UInt8(convertedColor.redComponent * 255),
      green: UInt8(convertedColor.greenComponent * 255),
      blue: UInt8(convertedColor.blueComponent * 255),
      alpha: UInt8(convertedColor.alphaComponent * 255)
    )
  }
#endif
  
  /// Converts to HSV color space
  public var hsv: HSV {
#if canImport(UIKit)
    return UIColor(
      red: CGFloat(redComponent) / 255.0,
      green: CGFloat(greenComponent) / 255.0,
      blue: CGFloat(blueComponent) / 255.0,
      alpha: CGFloat(alphaComponent) / 255.0
    ).hsv
#elseif canImport(AppKit)
    return NSColor(
      red: CGFloat(redComponent) / 255.0,
      green: CGFloat(greenComponent) / 255.0,
      blue: CGFloat(blueComponent) / 255.0,
      alpha: CGFloat(alphaComponent) / 255.0
    ).hsv
#endif
  }
  
  /// Bitmap info for CGContext
  public static let bitmapInfo = CGImageAlphaInfo.premultipliedLast.rawValue | CGBitmapInfo.byteOrder32Little.rawValue
  
  /// Equatable conformance
  public static func == (lhs: RGBA32, rhs: RGBA32) -> Bool {
    lhs.color == rhs.color
  }
}
