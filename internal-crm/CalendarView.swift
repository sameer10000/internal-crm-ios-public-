import SwiftUI

struct EventCard: View {
    let event: CalendarEvent

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(event.title)
                .font(.headline)

            HStack {
                Image(systemName: "clock")
                Text("\(formatTime(event.start)) - \(formatTime(event.end))")
            }
            .foregroundColor(.gray)

            if !event.location.isEmpty {
                Text(event.location)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(radius: 2)
    }

    private func formatTime(_ value: String) -> String {
        let formatter = ISO8601DateFormatter()

        guard let date = formatter.date(from: value) else {
            return value
        }

        let output = DateFormatter()
        output.timeStyle = .short
        return output.string(from: date)
    }
}

struct CalendarView: View {
    @State private var events: [CalendarEvent] = []
    @State private var selectedDate = Date()
    @State private var currentMonth = Date()
    @State private var showCreateEvent = false

    private let calendar = Calendar.current
    private let columns = Array(repeating: GridItem(.flexible()), count: 7)

    var body: some View {
        ScrollView {
                    VStack(spacing: 16) {
                        header

                        monthGrid

                        selectedDayHeader

                        let dayEvents = eventsForSelectedDate()

                        if dayEvents.isEmpty {
                            VStack(spacing: 10) {
                                Image(systemName: "calendar")
                                    .font(.largeTitle)
                                    .foregroundColor(.gray)

                                Text("No events for this day")
                                    .foregroundColor(.gray)
                            }
                            .padding(.top, 60)
                        } else {
                            LazyVStack(spacing: 12) {
                                ForEach(dayEvents) { event in
                                    EventCard(event: event)
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                    .padding(.bottom, 90)
                }
                .sheet(isPresented: $showCreateEvent) {
                    CreateCalendarEventView {
                        Task {
                            await loadEvents()
                        }
                    }
                }
                .task {
                    await loadEvents()
                }
            }

            private var header: some View {
                HStack {
                    Text("Calendar")
                        .font(.title2)
                        .bold()

                    Spacer()

                    Button {
                        showCreateEvent = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }

    private var monthGrid: some View {
        VStack(spacing: 12) {
            HStack {
                Button {
                    changeMonth(by: -1)
                } label: {
                    Image(systemName: "chevron.left")
                }

                Text(monthTitle(currentMonth))
                    .font(.headline)
                    .bold()

                Button {
                    changeMonth(by: 1)
                } label: {
                    Image(systemName: "chevron.right")
                }

                Spacer()

                Button("Today") {
                    selectedDate = Date()
                    currentMonth = Date()
                }
                .buttonStyle(.borderedProminent)
            }

            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(["S", "M", "T", "W", "T", "F", "S"], id: \.self) { day in
                    Text(day)
                        .font(.caption)
                        .bold()
                        .foregroundColor(.gray)
                }

                ForEach(daysInMonth(), id: \.self) { date in
                    if let date = date {
                        Button {
                            selectedDate = date
                        } label: {
                            VStack(spacing: 4) {
                                Text("\(calendar.component(.day, from: date))")
                                    .font(.subheadline)
                                    .foregroundColor(isSelected(date) ? .white : .primary)
                                    .frame(width: 36, height: 36)
                                    .background(isSelected(date) ? Color.blue : Color.clear)
                                    .clipShape(Circle())

                                Circle()
                                    .frame(width: 5, height: 5)
                                    .foregroundColor(hasEvent(on: date) ? .orange : .clear)
                            }
                        }
                    } else {
                        Text("")
                            .frame(width: 36, height: 36)
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(18)
        .shadow(radius: 2)
    }

    private var selectedDayHeader: some View {
        HStack {
            Text("Events")
                .font(.headline)

            Text(formattedSelectedDate())
                .foregroundColor(.gray)

            Spacer()
        }
    }

    private func loadEvents() async {
        do {
            events = try await CalendarAPI.shared.fetchEvents()
        } catch {
            print(error)
        }
    }

    private func changeMonth(by value: Int) {
        currentMonth = calendar.date(byAdding: .month, value: value, to: currentMonth) ?? currentMonth
    }

    private func monthTitle(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter.string(from: date)
    }

    private func daysInMonth() -> [Date?] {
        guard let monthInterval = calendar.dateInterval(of: .month, for: currentMonth),
              let firstWeek = calendar.dateInterval(of: .weekOfMonth, for: monthInterval.start),
              let lastWeek = calendar.dateInterval(of: .weekOfMonth, for: monthInterval.end.addingTimeInterval(-1))
        else {
            return []
        }

        var days: [Date?] = []
        var date = firstWeek.start

        while date < lastWeek.end {
            if calendar.isDate(date, equalTo: currentMonth, toGranularity: .month) {
                days.append(date)
            } else {
                days.append(nil)
            }

            date = calendar.date(byAdding: .day, value: 1, to: date)!
        }

        return days
    }

    private func isSelected(_ date: Date) -> Bool {
        calendar.isDate(date, inSameDayAs: selectedDate)
    }

    private func hasEvent(on date: Date) -> Bool {
        events.contains { event in
            guard let eventDate = parseDate(event.start) else { return false }
            return calendar.isDate(eventDate, inSameDayAs: date)
        }
    }

    private func eventsForSelectedDate() -> [CalendarEvent] {
        events
            .filter { event in
                guard let eventDate = parseDate(event.start) else { return false }
                return calendar.isDate(eventDate, inSameDayAs: selectedDate)
            }
            .sorted { first, second in
                guard let firstDate = parseDate(first.start),
                      let secondDate = parseDate(second.start)
                else {
                    return false
                }

                return firstDate < secondDate
            }
    }

    private func parseDate(_ value: String) -> Date? {
        ISO8601DateFormatter().date(from: value)
    }

    private func formattedSelectedDate() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return formatter.string(from: selectedDate)
    }
}
