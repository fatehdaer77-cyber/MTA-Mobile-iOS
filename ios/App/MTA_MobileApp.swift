import SwiftUI

@main
struct MTAMobileApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var serverAddress = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("MTA MOBILE")
                    .font(.largeTitle)
                    .bold()

                Text("Multiplayer for iOS")
                    .foregroundStyle(.secondary)

                TextField("Server IP:Port", text: $serverAddress)
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled()

                Button("CONNECT") {
                    print("Server: \(serverAddress)")
                }
                .buttonStyle(.borderedProminent)

                Spacer()

                Text("Development version 0.1")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()
            .navigationTitle("MTA Mobile")
        }
    }
}