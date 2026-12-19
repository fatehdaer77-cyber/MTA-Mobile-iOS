
import Foundation

struct MTAServer: Identifiable {
    let id: UUID
    let name: String
    let host: String
    let port: UInt16
    let players: Int
    let maxPlayers: Int

    init(
        id: UUID = UUID(),
        name: String,
        host: String,
        port: UInt16,
        players: Int = 0,
        maxPlayers: Int = 0
    ) {
        self.id = id
        self.name = name
        self.host = host
        self.port = port
        self.players = players
        self.maxPlayers = maxPlayers
    }

    var address: String {
        "\(host):\(port)"
    }
}
