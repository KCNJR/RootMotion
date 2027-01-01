import AVFoundation
import SwiftUI
import WebKit

/// Shows the Jazz Roots player. Everything it needs is inside the app, so it never uses the network.
struct PlayerView: UIViewRepresentable {
    func makeCoordinator() -> PlayerCoordinator { PlayerCoordinator() }

    func makeUIView(context: Context) -> WKWebView { context.coordinator.makeWebView() }

    func updateUIView(_ webView: WKWebView, context: Context) {}
}

/// Connects the player to the iPhone: sound, screen, phone calls, headphones and links.
@MainActor
final class PlayerCoordinator: NSObject, WKNavigationDelegate, WKScriptMessageHandler {
    private weak var webView: WKWebView?

    func makeWebView() -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.setURLSchemeHandler(BundledFiles(), forURLScheme: BundledFiles.scheme)
        configuration.mediaTypesRequiringUserActionForPlayback = []
        configuration.allowsInlineMediaPlayback = true
        configuration.userContentController.add(WeakMessageHandler(self), name: "jazz")
        addStartupScript("document.documentElement.classList.add('app');", to: configuration)
        #if DEBUG
        // The screenshot test opens the app on a chosen chart.
        if let state = ProcessInfo.processInfo.environment["JAZZ_STATE"] {
            addStartupScript("localStorage.setItem('jazzroots.v4', JSON.stringify(\(state)));", to: configuration)
        }
        #endif

        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = self
        webView.isOpaque = false
        webView.backgroundColor = UIColor(named: "LaunchBackground")
        webView.scrollView.backgroundColor = UIColor(named: "LaunchBackground")
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.scrollView.showsHorizontalScrollIndicator = false
        webView.allowsLinkPreview = false
        #if DEBUG
        webView.isInspectable = true
        #endif

        self.webView = webView
        startAudioSession()
        watchForInterruptions()
        webView.load(URLRequest(url: BundledFiles.startPage))
        return webView
    }

    private func addStartupScript(_ source: String, to configuration: WKWebViewConfiguration) {
        let script = WKUserScript(source: source, injectionTime: .atDocumentStart, forMainFrameOnly: true)
        configuration.userContentController.addUserScript(script)
    }

    // MARK: Sound

    /// The playback category lets the band be heard with the silent switch on.
    /// Starting the session can take a moment, so it happens away from the main thread.
    private func startAudioSession() {
        Self.audioQueue.async {
            let session = AVAudioSession.sharedInstance()
            do {
                try session.setCategory(.playback, mode: .default)
                try session.setActive(true)
            } catch {
                print("Audio session: \(error.localizedDescription)")
            }
        }
    }

    private static let audioQueue = DispatchQueue(label: "com.kevinnortness.jazzroots.audio")

    private func watchForInterruptions() {
        // A phone call, an alarm or another app taking over the sound
        observe(AVAudioSession.interruptionNotification, reading: AVAudioSessionInterruptionTypeKey) { player, value in
            switch AVAudioSession.InterruptionType(rawValue: value) {
            case .began: player.stopBand()
            case .ended: player.startAudioSession()
            default: break
            }
        }
        // Headphones unplugged: stop, rather than suddenly play out loud
        observe(AVAudioSession.routeChangeNotification, reading: AVAudioSessionRouteChangeReasonKey) { player, value in
            if AVAudioSession.RouteChangeReason(rawValue: value) == .oldDeviceUnavailable { player.stopBand() }
        }
        observe(UIApplication.didEnterBackgroundNotification) { player, _ in player.stopBand() }
        observe(UIApplication.willEnterForegroundNotification) { player, _ in player.startAudioSession() }
    }

    /// Runs the action on the main thread, with the number the notification carries (0 if it has none).
    private func observe(_ name: Notification.Name, reading key: String? = nil, action: @escaping @MainActor @Sendable (PlayerCoordinator, UInt) -> Void) {
        NotificationCenter.default.addObserver(forName: name, object: nil, queue: .main) { [weak self] note in
            let value = key.flatMap { note.userInfo?[$0] as? UInt } ?? 0
            MainActor.assumeIsolated {
                if let self { action(self, value) }
            }
        }
    }

    private func stopBand() {
        webView?.evaluateJavaScript("window.JazzRoots && window.JazzRoots.stop()", completionHandler: nil)
        UIApplication.shared.isIdleTimerDisabled = false
    }

    // MARK: Messages from the player

    func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
        guard let body = message.body as? [String: Any], let playing = body["playing"] as? Bool else { return }
        UIApplication.shared.isIdleTimerDisabled = playing   // keep the screen on while the band plays
    }

    // MARK: Navigation

    /// The credits link to outside pages. Those open in Safari.
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction) async -> WKNavigationActionPolicy {
        guard let url = navigationAction.request.url, url.scheme != BundledFiles.scheme else { return .allow }
        if navigationAction.navigationType == .linkActivated, url.scheme == "https" {
            _ = await UIApplication.shared.open(url)
        }
        return .cancel
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        webView.scrollView.pinchGestureRecognizer?.isEnabled = false
    }

    /// iOS can shut the player down when memory is short. Settings are saved, so loading it again is enough.
    func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
        UIApplication.shared.isIdleTimerDisabled = false
        webView.load(URLRequest(url: BundledFiles.startPage))
    }
}

/// WebKit holds its message handlers strongly. This one doesn't hold the coordinator.
private final class WeakMessageHandler: NSObject, WKScriptMessageHandler {
    private weak var target: WKScriptMessageHandler?

    init(_ target: WKScriptMessageHandler) { self.target = target }

    func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
        target?.userContentController(controller, didReceive: message)
    }
}
