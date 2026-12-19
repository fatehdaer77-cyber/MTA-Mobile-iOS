
import SwiftUI

struct ContentView: View {
    @State private var serverAddress = ""
    @State private var status = "Не подключено"

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.04, green: 0.06, blue: 0.10)
                    .ignoresSafeArea()

                VStack(spacing: 24) {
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
                        status = "Сетевой модуль ещё разрабатывается"
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.cyan)
                    .frame(maxWidth: .infinity)

                    NavigationLink(destination: ServerListView()) {
                        Text("СПИСОК СЕРВЕРОВ")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .tint(.cyan)

                    Text(status)
                        .foregroundStyle(.white.opacity(0.7))

                    Spacer()

                    Text("MTA Mobile iOS • Development 0.2")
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
