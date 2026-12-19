import Foundation
import Network

enum MTANetworkError: Error {
    case invalidAddress
    case connectionFailed
}

final class MTAServerConnection {

    private var connection: NWConnection?

    var onStatusChanged: ((String) -> Void)?

    func connect(host: String, port: UInt16) {
        disconnect()

        let endpointHost = NWEndpoint.Host(host)
        let endpointPort = NWEndpoint.Port(rawValue: port)!

        let parameters = NWParameters.tcp

        let newConnection = NWConnection(
            host: endpointHost,
            port: endpointPort,
            using: parameters
        )

        connection = newConnection

        newConnection.stateUpdateHandler = { [weak self] state in
            switch state {
            case .ready:
                self?.onStatusChanged?("TCP connected")

            case .failed:
                self?.onStatusChanged?("Connection failed")

            case .cancelled:
                self?.onStatusChanged?("Disconnected")

            case .preparing:
                self?.onStatusChanged?("Connecting...")

            default:
                break
            }
        }

        newConnection.start(queue: .main)
    }

    func disconnect() {
        connection?.cancel()
        connection = nil
    }
}