import SwiftUI
@main struct HelloAppApp: App { var body: some Scene { WindowGroup { ContentView() } } }
struct ContentView: View { @State private var count = 0; @State private var text = ""; var body: some View { VStack { Text("Count: \(count)").accessibilityIdentifier("counter"); Button("Increment") { count += 1 }.accessibilityIdentifier("increment"); TextField("Text", text: $text).accessibilityIdentifier("input"); Text(text).accessibilityIdentifier("echo") }.padding() } }
// fork
