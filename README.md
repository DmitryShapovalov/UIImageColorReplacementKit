# UIImage Color Replacement

A Swift library for UIImage that provides intelligent color replacement using HSV color space. This library allows you to replace specific colors in images while preserving natural lighting variations, shadows, and highlights.

## Features

- 🎨 **HSV-based color matching** - More accurate than RGB-based replacement
- 🌟 **Preserves natural variations** - Maintains shadows, highlights, and lighting effects
- ⚙️ **Configurable tolerance** - Fine-tune color matching precision
- 🖼️ **Non-destructive** - Returns a new image, preserves the original
- 📱 **iOS/macOS compatible** - Works with UIKit and SwiftUI
- 🚀 **Performance optimized** - Direct pixel buffer manipulation

## Installation

### Manual Installation

1. Copy the following files to your project:
   - `ColorReplacement.swift` (or integrate the extension code)
   - Required structures: `HSV`, `RGBA32`, and `UIColor` extensions

### Swift Package Manager

```swift
dependencies: [
    .package(url: "https://github.com/DmitryShapovalov/ColorReplacementKit.git", from: "1.0.0")
]
```

## Usage

### Basic Usage

```swift
import UIKit

let originalImage = UIImage(named: "your-image")!
let newImage = ColorReplacementKit.replaceColor(
    in: originalImage,
    fromColor: UIColor.blue,
    to: UIColor.red
)
```

### Advanced Usage with Custom Tolerances

```swift
let preciseReplacement = ColorReplacementKit.replaceColor(
    in: originalImage,
    fromColor: UIColor.fromHex("#8884FF"),
    to: UIColor.systemGreen,
    hueTolerance: 0.02,        // Very precise hue matching
    saturationTolerance: 0.5,  // Allow more saturation variation
    brightnessTolerance: 0.4   // Allow moderate brightness variation
)
```

### SwiftUI Integration

```swift
struct ContentView: View {
    var body: some View {
        VStack {
            if let originalImage = UIImage(named: "sample-image"),
               let modifiedImage = ColorReplacementKit.replaceColor(
                   in: originalImage,
                   fromColor: UIColor.blue,
                   to: UIColor.red
               ) {
                Image(uiImage: modifiedImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            }
        }
        .padding()
    }
}
```

## Parameters

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `fromColor` | `UIColor` | - | The source color to be replaced |
| `toColor` | `UIColor` | - | The target color for replacement |
| `hueTolerance` | `CGFloat` | `0.05` | Hue matching precision (0.0-1.0) |
| `saturationTolerance` | `CGFloat` | `0.3` | Saturation matching tolerance (0.0-1.0) |
| `brightnessTolerance` | `CGFloat` | `0.3` | Brightness matching tolerance (0.0-1.0) |

### Tolerance Guidelines

- **Hue Tolerance**: 
  - `0.01-0.05`: Very precise color matching
  - `0.05-0.1`: Standard precision (recommended)
  - `0.1+`: Loose matching, may catch similar colors

- **Saturation/Brightness Tolerance**:
  - `0.1-0.3`: Conservative matching
  - `0.3-0.5`: Standard range (recommended)
  - `0.5+`: Liberal matching, includes very light/dark variants

## How It Works

The extension uses HSV (Hue, Saturation, Value) color space instead of RGB for more intuitive color matching:

1. **Color Space Conversion**: Converts the image to RGBA32 format for pixel manipulation
2. **HSV Analysis**: Each pixel is converted to HSV color space
3. **Intelligent Matching**: Compares pixels against the target color using configurable tolerances
4. **Variation Preservation**: Calculates brightness and saturation ratios to maintain natural color variations
5. **Selective Replacement**: Only replaces colors with sufficient saturation (ignores grayscale)

## Examples

### Before and After

| Original | After Replacement |
|----------|------------------|
| Blue shirt in photo | Red shirt with preserved shadows/highlights |
| Green logo | Brand blue with maintained lighting |

## Requirements

- iOS 12.0+ / macOS 10.14+
- Swift 5.0+
- Xcode 11.0+

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Inspired by advanced color theory and HSV color space benefits
- Built for the iOS/macOS development community
- Optimized for real-world image processing needs

## Support

If you find this library helpful, please ⭐ star the repository!

For issues and feature requests, please use the [GitHub Issues](https://github.com/DmitryShapovalov/ColorReplacementKit/issues) page.
