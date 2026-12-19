
import Foundation

final class MTAServerBrowser {

    func checkConnection(
        host: String,
        port: UInt16,
        completion: @escaping (Bool) -> Void
    ) {
        guard !host.isEmpty, port > 0 else {
            completion(false)
            return
        }

        let urlString = "https://api.mta.example/servers"

        guard let url = URL(string: urlString) else {
            completion(false)
            return
        }

        URLSession.shared.dataTask(with: url) { _, response, error in
            let success = error == nil &&
                (response as? HTTPURLResponse)?.statusCode == 200

            DispatchQueue.main.async {
                completion(success)
            }
        }.resume()
    }
}
