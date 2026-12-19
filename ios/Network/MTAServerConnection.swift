
import Foundation
import Network

final class MTAServerConnection {

    private var connection: NWConnection?

    var onStatusChanged: ((String) -> Void)?

    func connect(host: String, port: UInt16) {
        disconnect()

        guard let endpointPort = NWEndpoint.Port(rawValue: port) else {
            onStatusChanged?("Invalid port")
            return
        }

        let newConnection = NWConnection(
            host: NWEndpoint.Host(host),
            port: endpointPort,
            using: .tcp
        )

        connection = newConnection

        newConnection.stateUpdateHandler = { [weak self] state in
            DispatchQueue.main.async {
                switch state {
                case .ready:
                    self?.onStatusChanged?("TCP connected")
                case .failed(let error):
                    self?.onStatusChanged?("Connection failed: \(error.localizedDescription)")
                case .cancelled:
                    self?.onStatusChanged?("Disconnected")
                case .preparing:
                    self?.onStatusChanged?("Connecting...")
                default:
                    break
                }
            }
        }

        newConnection.start(queue: .global())
    }

    func disconnect() {
        connection?.cancel()
        connection = nil
    }
}
