//
//  FeedbackViewModel.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import Observation
import UIKit

@Observable
final class FeedbackViewModel {
    var message = ""
    var email = ""
    var isResultShown = false
    private(set) var isSending = false
    private(set) var isSent = false

    // TODO(ahmed): deploy feedback/Code.gs and put its url here (ends with /exec). without it nothing is sent
    private let scriptUrl = ""

    var canSend: Bool {
        !isSending
            && !message.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && (email.isEmpty || email.contains("@"))
    }

    func send() async {
        isSending = true
        isSent = await post()
        isSending = false
        isResultShown = true
    }

    private func post() async -> Bool {
        guard let url = URL(string: scriptUrl) else { return false }

        let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String
        let body = [
            "message": message,
            "email": email,
            "app": version ?? "",
            "ios": UIDevice.current.systemVersion,
        ]

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try? JSONEncoder().encode(body)

        /// google answers 200 for errors too, so only the script's own ok counts
        let data = try? await URLSession.shared.data(for: request).0
        return data == Data("ok".utf8)
    }
}
