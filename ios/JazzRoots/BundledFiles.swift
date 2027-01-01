import Foundation
import WebKit

/// Serves the player's own files from inside the app, at jazzroots://app/
final class BundledFiles: NSObject, WKURLSchemeHandler {
    static let scheme = "jazzroots"
    static let startPage = URL(string: "jazzroots://app/index.html")!

    private let types = ["html": "text/html", "js": "text/javascript", "woff2": "font/woff2", "png": "image/png"]

    func webView(_ webView: WKWebView, start task: WKURLSchemeTask) {
        guard let url = task.request.url,
              let type = types[url.pathExtension],
              let file = fileURL(for: url.path),
              let data = try? Data(contentsOf: file, options: .mappedIfSafe),
              let response = HTTPURLResponse(url: url, statusCode: 200, httpVersion: "HTTP/1.1", headerFields: [
                  "Content-Type": type.hasPrefix("text/") ? "\(type); charset=utf-8" : type,
                  "Content-Length": String(data.count)
              ])
        else {
            task.didFailWithError(URLError(.fileDoesNotExist))
            return
        }
        task.didReceive(response)
        task.didReceive(data)
        task.didFinish()
    }

    func webView(_ webView: WKWebView, stop task: WKURLSchemeTask) {}

    /// Only files inside the app are ever returned.
    private func fileURL(for path: String) -> URL? {
        guard !path.contains(".."), let root = Bundle.main.resourceURL else { return nil }
        return root.appendingPathComponent(String(path.drop(while: { $0 == "/" })))
    }
}
