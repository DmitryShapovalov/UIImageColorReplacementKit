//
//  ColorReplacementExampleApp.swift
//  ColorReplacementExample
//
//  Created by Dmytro Shapovalov
//  Copyright © 2025 ColorReplacementKit. All rights reserved.
//

import SwiftUI
import ColorReplacementKit

struct ContentView: View {
  @State private var sourceColor = Color.blue
  @State private var targetColor = Color.red
  @State private var hueTolerance: Double = 0.05
  @State private var saturationTolerance: Double = 0.3
  @State private var brightnessTolerance: Double = 0.3
  
  var body: some View {
    NavigationView {
      ScrollView {
        VStack(spacing: 20) {
          // Header
          VStack {
            Text("ColorReplacementKit")
              .font(.largeTitle)
            
            Text("HSV-Based Color Replacement Demo")
              .font(.subheadline)
              .foregroundColor(.secondary)
          }
          .padding()
          
          // Image Demo
          VStack(spacing: 15) {
            Text("Color Replacement Demo")
              .font(.headline)
            
            HStack(spacing: 20) {
              VStack {
                Text("Original")
                  .font(.caption)
                  .foregroundColor(.secondary)
                
                if let originalImage = UIImage(named: "test_image") {
                  Image(uiImage: originalImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .cornerRadius(8)
                }
              }
              
              VStack {
                Text("Replaced")
                  .font(.caption)
                  .foregroundColor(.secondary)
                
                if let originalImage = UIImage(named: "test_image"),
                   let replacedImage = ColorReplacementKit.replaceColor(
                    in: originalImage,
                    fromColor: UIColor(sourceColor),
                    to: UIColor(targetColor),
                    hueTolerance: hueTolerance,
                    saturationTolerance: saturationTolerance,
                    brightnessTolerance: brightnessTolerance
                   ) {
                  Image(uiImage: replacedImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .cornerRadius(8)
                }
              }
            }
          }
          .padding()
          .background(Color.gray.opacity(0.1))
          .cornerRadius(10)
          
          // Color Selection
          VStack(alignment: .leading, spacing: 15) {
            Text("Color Selection")
              .font(.headline)
            
            HStack {
              Text("From:")
              ColorPicker("Source Color", selection: $sourceColor)
                .labelsHidden()
              
              Spacer()
              
              Text("To:")
              ColorPicker("Target Color", selection: $targetColor)
                .labelsHidden()
            }
          }
          .padding()
          .background(Color.gray.opacity(0.1))
          .cornerRadius(10)
          
          // Tolerance Controls
          VStack(alignment: .leading, spacing: 15) {
              Text("Tolerance Settings")
                  .font(.headline)
              
              VStack(spacing: 10) {
                  HStack {
                      Text("Hue Tolerance:")
                      Spacer()
                      Text(String(format: "%.2f", hueTolerance))
                          .foregroundColor(.secondary)
                  }
                  Slider(value: $hueTolerance, in: 0...0.2, step: 0.01)
                  
                  HStack {
                      Text("Saturation Tolerance:")
                      Spacer()
                      Text(String(format: "%.2f", saturationTolerance))
                          .foregroundColor(.secondary)
                  }
                  Slider(value: $saturationTolerance, in: 0...1, step: 0.1)
                  
                  HStack {
                      Text("Brightness Tolerance:")
                      Spacer()
                      Text(String(format: "%.2f", brightnessTolerance))
                          .foregroundColor(.secondary)
                  }
                  Slider(value: $brightnessTolerance, in: 0...1, step: 0.1)
              }
          }
          .padding()
          .background(Color.gray.opacity(0.1))
          .cornerRadius(10)
          
          Spacer(minLength: 50)
        }
        .padding()
      }
      .navigationBarHidden(true)
    }
  }
}

#Preview {
  ContentView()
}
