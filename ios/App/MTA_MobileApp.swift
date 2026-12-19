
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
            ZStack {
                Color(red: 0.04, green: 0.06, blue: 0.10)
                    .ignoresSafeArea()

                VStack(spacing: 22) {
                    Spacer()

                    Text("MTA")
                        .font(.system(size: 58, weight: .black))
                        .foregroundStyle(.white)

                    Text("MOBILE")
                        .font(.title2.bold())
                        .foregroundStyle(.cyan)

                    TextField("Server IP:Port", text: $serverAddress)
                        .textFieldStyle(.roundedBorder)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)

                    VStack(spacing: 12) {
                        Button("CONNECT") {
                            guard let address = MTAServerAddress.parse(serverAddress) else {
                                status = "Invalid server address"
                                return
                            }

                            connection.onStatusChanged = { newStatus in
                                DispatchQueue.main.async {
                                    status = newStatus
                                }
                            }

                            connection.connect(
                                host: address.host,
                                port: address.port
                            )
                        }
                        .buttonStyle(.borderedProminent)

                        Button("DISCONNECT") {
                            connection.disconnect()
                            status = "Disconnected"
                        }
                        .buttonStyle(.bordered)
                    }

                    NavigationLink(destination: ServerListView()) {
                        Text("SERVER LIST")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .tint(.cyan)

                    Text(status)
                        .foregroundStyle(.white.opacity(0.7))

                    Spacer()

                    Text("MTA Mobile iOS • Version 0.2")
                        .font(.caption)
                        .foregroundStyle(.gray)
                }
                .padding(24)
            }
            .toolbar(.hidden)
        }
        .preferredColorScheme(.dark)
    }
}
