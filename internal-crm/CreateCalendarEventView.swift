import SwiftUI

struct CreateCalendarEventView: View {
    @Environment(\.dismiss) private var dismiss

    let onCreated: () -> Void

    @State private var title = ""
    @State private var description = ""
    @State private var location = ""
    @State private var startDate = Date()
    @State private var endDate = Date().addingTimeInterval(1800)

    var body: some View {
        NavigationStack {
            Form {
                Section("Event") {
                    TextField("Title", text: $title)
                    TextField("Description", text: $description)
                    TextField("Location", text: $location)

                    DatePicker("Start", selection: $startDate)
                    DatePicker("End", selection: $endDate)
                }

                Button("Create Event") {
                    Task {
                        await createEvent()
                    }
                }
                .disabled(title.isEmpty)
            }
            .navigationTitle("New Event")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }

    private func createEvent() async {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime]

        do {
            try await CalendarAPI.shared.createEvent(
                title: title,
                description: description,
                location: location,
                startTime: formatter.string(from: startDate),
                endTime: formatter.string(from: endDate)
            )

            onCreated()
            dismiss()
        } catch {
            print(error)
        }
    }
}
