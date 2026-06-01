import Foundation

struct CreateCalendarEventRequest: Codable {
    let title: String
    let description: String
    let location: String
    let startTime: String
    let endTime: String
}

final class CalendarAPI {
    static let shared = CalendarAPI()

    private let baseURL = "https://shamrock-pointed-flavoring.ngrok-free.dev"

    func fetchEvents() async throws -> [CalendarEvent] {
        let url = URL(string: "\(baseURL)/calendar/events")!
        let (data, _) = try await URLSession.shared.data(from: url)

        return try JSONDecoder().decode([CalendarEvent].self, from: data)
    }

    func createEvent(
        title: String,
        description: String,
        location: String,
        startTime: String,
        endTime: String
    ) async throws {
        let url = URL(string: "\(baseURL)/calendar/events")!

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body = CreateCalendarEventRequest(
            title: title,
            description: description,
            location: location,
            startTime: startTime,
            endTime: endTime
        )

        request.httpBody = try JSONEncoder().encode(body)

        _ = try await URLSession.shared.data(for: request)
    }
}

