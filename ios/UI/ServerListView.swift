import SwiftUI

struct ServerListView: View {
    let servers = MTAServerList.servers

    var body: some View {
        NavigationStack {
            List(servers) { server in
                VStack(alignment: .leading, spacing: 6) {
                    Text(server.name)
                        .font(.headline)

                    Text(server.address)
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Text("Игроки: \(server.players)/\(server.maxPlayers)")
                        .font(.caption)
                }
            }
            .navigationTitle("MTA Servers")
        }
    }
}