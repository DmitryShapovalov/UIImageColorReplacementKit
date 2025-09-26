//
//  ColorReplacementKitTests.swift
//  ColorReplacementKitTests
//
//  Created by Dmytro Shapovalov
//  Copyright © 2025 ColorReplacementKit. All rights reserved.
//

import Testing
@testable import ColorReplacementKit

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

@Suite
struct ColorReplacementKitTests {
  
  let accuracy = 0.01
  
  @Test("Testing HSV color creation")
  func HSVColorCreation() {
    let hsv = HSV(hue: 0.5, saturation: 0.8, brightness: 0.9, alpha: 1.0)
    
    #expect(hsv.hue === (0.5, accuracy))
    #expect(hsv.saturation === (0.8, accuracy))
    #expect(hsv.brightness === (0.9, accuracy))
    #expect(hsv.alpha === (1.0, accuracy))
  }
  
  @Test("Testing RGBA32 color creation")
  func RGBA32Creation() {
    let rgba = RGBA32(red: 255, green: 128, blue: 64, alpha: 255)

    #expect(rgba.redComponent == 255)
    #expect(rgba.greenComponent == 128)
    #expect(rgba.blueComponent == 64)
    #expect(rgba.alphaComponent == 255)
  }
  
#if canImport(UIKit)
  
  @Test("Testing UIColor hex extensions")
  func uiColorHexConversion() {
    let color = UIColor.fromHex("#FF8040")
    var red: CGFloat = 0, green: CGFloat = 0, blue: CGFloat = 0, alpha: CGFloat = 0
    color.getRed(&red, green: &green, blue: &blue, alpha: &alpha)
    
    #expect(red === (1.0, accuracy))
    #expect(green === (0.5, accuracy))
    #expect(blue === (0.25, accuracy))
    #expect(alpha === (1.0, accuracy))
  }
  
  @Test("Testing UIColor HSV conversion")
  func uiColorHSVConversion() {
    let color = UIColor.red
    let hsv = color.hsv
    
    #expect(hsv.hue === (0.0, accuracy))
    #expect(hsv.saturation === (1.0, accuracy))
    #expect(hsv.brightness === (1.0, accuracy))
  }
  
  @Test("Testing image color replacement")
  func imageColorReplacement() {
    // Create a simple test image
    let size = CGSize(width: 10, height: 10)
    UIGraphicsBeginImageContextWithOptions(size, false, 0)
    UIColor.blue.setFill()
    UIRectFill(CGRect(origin: .zero, size: size))
    let testImage = UIGraphicsGetImageFromCurrentImageContext()!
    UIGraphicsEndImageContext()
    
    // Test color replacement
    let replacedImage = ColorReplacementKit.replaceColor(in: testImage, fromColor: .blue, to: .red)

    #expect(replacedImage != nil)
    #expect(testImage != replacedImage)
  }
#endif
}
