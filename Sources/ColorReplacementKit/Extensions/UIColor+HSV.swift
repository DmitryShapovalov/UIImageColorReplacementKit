//
//  UIColor+HSV.swift
//  ColorReplacementKit
//
//  Created by Dmytro Shapovalov
//  Copyright © 2025 ColorReplacementKit. All rights reserved.
//

import Foundation
import CoreGraphics

#if canImport(UIKit)
import UIKit

public extension UIColor {
  /// Converts UIColor to HSV color space
  var hsv: HSV {
    var hue: CGFloat = 0
    var saturation: CGFloat = 0
    var brightness: CGFloat = 0
    var alpha: CGFloat = 0
    
    getHue(&hue, saturation: &saturation, brightness: &brightness, alpha: &alpha)
    
    return HSV(hue: hue, saturation: saturation, brightness: brightness, alpha: alpha)
  }
  
  /// Creates a UIColor from a hex string
  /// - Parameter hex: Hex string (e.g., "#FF0000", "FF0000", "#RGB", "ARGB")
  /// - Returns: UIColor instance
  static func fromHex(_ hex: String) -> UIColor {
    let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
    var int: UInt64 = 0
    Scanner(string: hex).scanHexInt64(&int)
    let a, r, g, b: UInt64
    switch hex.count {
    case 3: // RGB (12-bit)
      (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
    case 6: // RGB (24-bit)
      (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
    case 8: // ARGB (32-bit)
      (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
    default:
      (a, r, g, b) = (1, 1, 1, 0)
    }
    
    return UIColor(
      red: CGFloat(r) / 255,
      green: CGFloat(g) / 255,
      blue: CGFloat(b) / 255,
      alpha: CGFloat(a) / 255
    )
  }
}

#elseif canImport(AppKit)
import AppKit

public extension NSColor {
  /// Converts NSColor to HSV color space
  var hsv: HSV {
    let convertedColor = self.usingColorSpace(.deviceRGB) ?? NSColor.black
    var hue: CGFloat = 0
    var saturation: CGFloat = 0
    var brightness: CGFloat = 0
    var alpha: CGFloat = 0
    
    convertedColor.getHue(&hue, saturation: &saturation, brightness: &brightness, alpha: &alpha)
    
    return HSV(hue: hue, saturation: saturation, brightness: brightness, alpha: alpha)
  }
  
  /// Creates an NSColor from a hex string
  /// - Parameter hex: Hex string (e.g., "#FF0000", "FF0000", "#RGB", "ARGB")
  /// - Returns: NSColor instance
  static func fromHex(_ hex: String) -> NSColor {
    let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
    var int: UInt64 = 0
    Scanner(string: hex).scanHexInt64(&int)
    let a, r, g, b: UInt64
    switch hex.count {
    case 3: // RGB (12-bit)
      (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
    case 6: // RGB (24-bit)
      (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
    case 8: // ARGB (32-bit)
      (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
    default:
      (a, r, g, b) = (1, 1, 1, 0)
    }
    
    return NSColor(
      red: CGFloat(r) / 255,
      green: CGFloat(g) / 255,
      blue: CGFloat(b) / 255,
      alpha: CGFloat(a) / 255
    )
  }
}
#endif
