//
//  EmailApi.swift
//  internal-crm
//
//  Created by Sameer on 31/05/26.
//

import Foundation
import UIKit

struct EmailsResponse: Codable{
    let emails: [EmailMessage]
    let nextPageToken: String?
}
final class EmailAPI {

    static let shared = EmailAPI()

    private let baseURL = "https://shamrock-pointed-flavoring.ngrok-free.dev"

    func connectGmail() {

        guard let url = URL(
            string: "\(baseURL)/auth/google/start"
        ) else {
            return
        }

        UIApplication.shared.open(url)
    }

    func gmailStatus() async throws -> Bool {

        let url = URL(
            string: "\(baseURL)/gmail/status"
        )!

        let (data, _) =
            try await URLSession.shared.data(from: url)

        struct Response: Codable {
            let connected: Bool
        }

        let result =
            try JSONDecoder().decode(
                Response.self,
                from: data
            )

        return result.connected
    }
    func sendEmail(to: String, subject: String, body: String) async throws {
            let url = URL(string: "\(baseURL)/gmail/send")!

            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")

            let payload = [
                "to": to,
                "subject": subject,
                "body": body
            ]

            request.httpBody = try JSONSerialization.data(withJSONObject: payload)

            _ = try await URLSession.shared.data(for: request)
        }
    
    func fetchEmails(pageToken: String? = nil) async throws -> EmailsResponse {
            var components = URLComponents(string: "\(baseURL)/gmail/emails")!

            if let pageToken = pageToken {
                components.queryItems = [
                    URLQueryItem(name: "pageToken", value: pageToken)
                ]
            }

            let url = components.url!
            let (data, _) = try await URLSession.shared.data(from: url)

            return try JSONDecoder().decode(EmailsResponse.self, from: data)
        }

}
