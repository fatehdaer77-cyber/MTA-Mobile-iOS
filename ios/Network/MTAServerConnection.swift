import Foundation
import Network

final class MTAServerConnection {
    private var connection: NWConnection?
    var onStatusChanged: ((String) -> Void)?

    func connect(host: String, port: UInt16) {
        disconnect()

        guard let endpointPort = NWEndpoint.Port(rawValue: port) else {
            onStatusChanged?("Неверный порт")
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
                    self?.onStatusChanged?("TCP подключён")
                case .failed(let error):
                    self?.onStatusChanged?("Ошибка: \(error.localizedDescription)")
                case .cancelled:
                    self?.onStatusChanged?("Отключено")
                case .preparing:
                    self?.onStatusChanged?("Подключение...")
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
            