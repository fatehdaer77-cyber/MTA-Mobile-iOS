import SwiftUI

struct ContentView: View {
    @State private var serverAddress = ""
    @State private var status = "Не подключено"
    @State private var connection = MTAServerConnection()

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

                    TextField("IP сервера:порт", text: $serverAddress)
                        .textFieldStyle(.roundedBorder)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)

                    Button("ПОДКЛЮЧИТЬСЯ") {
                        guard let address =
                            MTAServerAddress.parse(serverAddress) else {
                            status = "Неверный адрес сервера"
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
                    .tint(.cyan)

                    Button("ОТКЛЮЧИТЬСЯ") {
                        connection.disconnect()
                        status = "Отключено"
                    }
                    .buttonStyle(.bordered)

                    NavigationLink("СПИСОК СЕРВЕРОВ") {
                        ServerListView()
                    }
                    .foregroundStyle(.cyan)

                    Text(status)
                        .foregroundStyle(.white.opacity(0.7))

                    Spacer()

                    Text("MTA Mobile iOS • Development")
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