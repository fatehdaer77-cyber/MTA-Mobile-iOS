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
    @State private var status = "Not connected"

    private let connection = MTAServerConnection()

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("MTA MOBILE")
                    .font(.largeTitle)
                    .bold()

                TextField("Server IP:Port", text: $serverAddress)
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled()

                Button("CONNECT") {
                    guard let address = MTAServerAddress.parse(serverAddress) else {
                        status = "Invalid server address"
                        return
                    }

                    connection.onStatusChanged = { newStatus in
                        status = newStatus
                    }

                    connection.connect(
                        host: address.host,
                        port: address.port
                    )
                }
                .buttonStyle(.borderedProminent)

                Text(status)
                    .foregroundStyle(.secondary)

                Spacer()

                Text("Development version 0.1")
                    .font(.caption)
            }
            .padding()
            .navigationTitle("MTA Mobile")
        }
    }
}