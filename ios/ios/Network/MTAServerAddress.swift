import Foundation

struct MTAServerAddress {
    let host: String
    let port: UInt16

    static func parse(_ input: String) -> MTAServerAddress? {
        let value = input.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard let separator = value.lastIndex(of: ":") else {
            return nil
        }

        let host = String(value[..<separator])
        let portText = String(value[value.index(after: separator)...])

        guard !host.isEmpty,
              let port = UInt16(portText),
              port > 0 else {
            return nil
        }

        return MTAServerAddress(
            host: host,
            port: port
        )
    }
}