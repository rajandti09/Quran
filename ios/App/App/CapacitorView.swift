import SwiftUI
import UIKit
import WebKit
import AVFoundation
import Capacitor

public struct CapacitorView: UIViewControllerRepresentable {
    public func makeUIViewController(context: Context) -> CAPBridgeViewController {
        QuranViewController()
    }

    public func updateUIViewController(_ vc: CAPBridgeViewController, context: Context) {}
}

/// Adds what the page cannot do by itself on iPhone: print or save a PDF, share an ayah,
/// keep the screen on while an ayah plays, and keep the recitation playing in the background.
final class QuranViewController: CAPBridgeViewController, WKScriptMessageHandler {
    override func capacitorDidLoad() {
        super.capacitorDidLoad()
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .spokenAudio)
        webView?.configuration.userContentController.add(self, name: "quranApp")
    }

    func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
        guard message.frameInfo.isMainFrame, let body = message.body as? [String: Any], let action = body["a"] as? String else { return }
        switch action {
        case "print":
            guard let web = webView else { return }
            let job = UIPrintInteractionController.shared
            let info = UIPrintInfo(dictionary: nil)
            info.outputType = .general
            info.jobName = body["t"] as? String ?? "Al-Quran"
            job.printInfo = info
            job.printFormatter = web.viewPrintFormatter()
            job.present(from: CGRect(x: view.bounds.midX, y: 60, width: 1, height: 1), in: view, animated: true, completionHandler: nil)
        case "share":
            guard let text = body["t"] as? String else { return }
            let sheet = UIActivityViewController(activityItems: [text], applicationActivities: nil)
            sheet.popoverPresentationController?.sourceView = view
            sheet.popoverPresentationController?.sourceRect = CGRect(x: view.bounds.midX, y: view.bounds.midY, width: 1, height: 1)
            present(sheet, animated: true)
        case "awake":
            UIApplication.shared.isIdleTimerDisabled = body["v"] as? Bool ?? false
        default:
            break
        }
    }
}
