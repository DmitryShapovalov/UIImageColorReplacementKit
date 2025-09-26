//
//  HSV.swift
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

/// Represents a color in HSV (Hue, Saturation, Value/Brightness) color space
public struct HSV {
  /// Hue component (0.0 to 1.0)
  public var hue: CGFloat
  
  /// Saturation component (0.0 to 1.0)
  public var saturation: CGFloat
  
  /// Brightness/Value component (0.0 to 1.0)
  public var brightness: CGFloat
  
  /// Alpha component (0.0 to 1.0)
  public var alpha: CGFloat
  
  /// Creates an HSV color
  /// - Parameters:
  ///   - hue: Hue value (0.0 to 1.0)
  ///   - saturation: Saturation value (0.0 to 1.0)
  ///   - brightness: Brightness value (0.0 to 1.0)
  ///   - alpha: Alpha value (0.0 to 1.0)
  public init(hue: CGFloat, saturation: CGFloat, brightness: CGFloat, alpha: CGFloat) {
    self.hue = hue
    self.saturation = saturation
    self.brightness = brightness
    self.alpha = alpha
  }
  
#if canImport(UIKit)
  /// Converts HSV to UIColor
  public var uiColor: UIColor {
    UIColor(hue: hue, saturation: saturation, brightness: brightness, alpha: alpha)
  }
#endif
  
#if canImport(AppKit)
  /// Converts HSV to NSColor (macOS)
  public var nsColor: NSColor {
    NSColor(hue: hue, saturation: saturation, brightness: brightness, alpha: alpha)
  }
#endif
}
