
import Foundation

final class MTAServerBrowser {

    func checkAddress(
        host: String,
        port: UInt16,
        completion: @escaping (Bool) -> Void
    ) {
        guard !host.isEmpty, port > 0 else {
            completion(false)
            return
        }

        completion(true)
    }
}

