
import Foundation

enum MTANetworkProtocol {

    static let defaultPort: UInt16 = 22003

    enum ConnectionStatus {
        case disconnected
        case connecting
        case connected
        case failed
    }

    static func validate(
        host: String,
        port: UInt16
    ) -> Bool {
        return !host.isEmpty && port > 0
    }
}
