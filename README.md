# InscribedScreen

A SwiftUI modifier that fits an overlay inside the continuous rounded corners of its container. It uses the smallest equal inset on all four sides, within 0.01 pt.

[Screenshots](#screenshots) · [Demo](#demo)

## Installation

In Xcode, choose **File → Add Package Dependencies**, enter the repository URL below, and add the `InscribedScreen` library to your app target.

```text
https://github.com/qiyangdev/InscribedScreen.git
```

For a Swift package, add this dependency to `Package.swift` and include `"InscribedScreen"` in your target’s dependencies.

```swift
.package(url: "https://github.com/qiyangdev/InscribedScreen.git", from: "1.0.0")
```

Requires Swift tools 6.4 and iOS, iPadOS, macOS, Mac Catalyst, tvOS, watchOS, or visionOS 27 or later.

## Usage

Apply the modifier at the window root for a screen-sized overlay.

```swift
import InscribedScreen
import SwiftUI

struct ContentView: View {
    var body: some View {
        Text("Hello, world!")
            .overlayInInscribedRect {
                Rectangle()
                    .strokeBorder(lineWidth: 1)
            }
    }
}
```

The modified view fills the available space. Only the overlay ignores the safe area, so it can overlap system controls. When SwiftUI reports no corner radii or all corners are square, the overlay uses the full bounds.

The overlay clips its contents. To fill the rectangle with a photo, use an image from your app’s asset catalog.

```swift
Color.clear
    .overlayInInscribedRect {
        Image("grandTeton")
            .resizable()
            .scaledToFill()
    }
```

The photo example uses [Grand Teton National Park Mountains](https://commons.wikimedia.org/wiki/File:Grand_Teton_National_Park_Mountains.jpg) by The People's Internet (CC0).

## Screenshots

The border and photo use the same inscribed rectangle. Select a screenshot to see it at full resolution.

| iPhone Duo · Outer display | iPhone 18 Pro |
| :---: | :---: |
| [<img src="Screenshots/iphone-duo-border.png" width="222" alt="One-point border on iPhone Duo, Outer display">](Screenshots/iphone-duo-border.png) [<img src="Screenshots/iphone-duo-photo.png" width="222" alt="Grand Teton photo on iPhone Duo, Outer display">](Screenshots/iphone-duo-photo.png) | [<img src="Screenshots/iphone-18-pro-border.png" width="150" alt="One-point border on iPhone 18 Pro">](Screenshots/iphone-18-pro-border.png) [<img src="Screenshots/iphone-18-pro-photo.png" width="150" alt="Grand Teton photo on iPhone 18 Pro">](Screenshots/iphone-18-pro-photo.png) |

| iPad Pro · 11-inch | Apple Watch Ultra 4 |
| :---: | :---: |
| [<img src="Screenshots/ipad-pro-border.png" width="222" alt="One-point border on iPad Pro, 11-inch">](Screenshots/ipad-pro-border.png) [<img src="Screenshots/ipad-pro-photo.png" width="222" alt="Grand Teton photo on iPad Pro, 11-inch">](Screenshots/ipad-pro-photo.png) | [<img src="Screenshots/watch-ultra-border.png" width="188" alt="One-point border on Apple Watch Ultra 4">](Screenshots/watch-ultra-border.png) [<img src="Screenshots/watch-ultra-photo.png" width="188" alt="Grand Teton photo on Apple Watch Ultra 4">](Screenshots/watch-ultra-photo.png) |

| Platform | Border | Photo |
| --- | :---: | :---: |
| macOS | [<img src="Screenshots/macos-border.png" width="350" alt="One-point border on macOS">](Screenshots/macos-border.png) | [<img src="Screenshots/macos-photo.png" width="350" alt="Grand Teton photo on macOS">](Screenshots/macos-photo.png) |
| Mac Catalyst | [<img src="Screenshots/catalyst-border.png" width="350" alt="One-point border on Mac Catalyst">](Screenshots/catalyst-border.png) | [<img src="Screenshots/catalyst-photo.png" width="350" alt="Grand Teton photo on Mac Catalyst">](Screenshots/catalyst-photo.png) |
| tvOS · Apple TV 4K | [<img src="Screenshots/apple-tv-border.png" width="350" alt="One-point border on tvOS, Apple TV 4K">](Screenshots/apple-tv-border.png) | [<img src="Screenshots/apple-tv-photo.png" width="350" alt="Grand Teton photo on tvOS, Apple TV 4K">](Screenshots/apple-tv-photo.png) |
| visionOS · Apple Vision Pro | [<img src="Screenshots/vision-border.jpg" width="350" alt="One-point border on visionOS, Apple Vision Pro">](Screenshots/vision-border.jpg) | [<img src="Screenshots/vision-photo.jpg" width="350" alt="Grand Teton photo on visionOS, Apple Vision Pro">](Screenshots/vision-photo.jpg) |

The Mac screenshots show native macOS and Mac Catalyst windows. The other screenshots come from the iOS, iPadOS and watchOS 27.3 simulators and the tvOS and visionOS 27.2 simulators. The iPhone, iPad and Apple Watch frames were added with `frames-cli`.

The inset accounts for rounded corners only. Content can still extend behind the camera, Dynamic Island, clock or window controls. On Apple TV, the rectangle fills the screen.

## Demo

Open [Demo/Demo.xcodeproj](Demo/Demo.xcodeproj) in Xcode, select an iPhone or iPad simulator running version 27 or later, and press **⌘R** with either scheme selected.

| Scheme | Result |
| --- | --- |
| `Demo - Border` | A one-point white border around “Hello, world!” |
| `Demo - Photo` | The bundled Grand Teton photo clipped to the same rectangle |

Both schemes run the [iPhone and iPad screenshot code](Demo/Sources/ContentView.swift). The photo scheme passes the `photo` launch argument. The demo links the local package and keeps its image asset separate from the library. The other platforms used the same two overlays in platform-specific windows.
