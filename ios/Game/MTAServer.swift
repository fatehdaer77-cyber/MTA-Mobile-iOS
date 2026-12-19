
import Foundation

struct MTAServer: Identifiable {
    let id = UUID()
    let name: String
    let host: String
    let port: UInt16
    let players: Int
    let maxPlayers: Int

    var address: String {
        "\(host):\(port)"
    }
}
