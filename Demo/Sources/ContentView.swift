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

#Preview {
    ContentView()
}

@main
struct DemoApp: App {
    var body: some Scene {
        WindowGroup {
            Group {
                if CommandLine.arguments.contains("photo") {
                    Color.clear
                        .overlayInInscribedRect {
                            Image("grandTeton")
                                .resizable()
                                .scaledToFill()
                        }
                } else {
                    ContentView()
                }
            }
            .statusBarHidden()
            .persistentSystemOverlays(.hidden)
            .preferredColorScheme(.dark)
        }
    }
}
