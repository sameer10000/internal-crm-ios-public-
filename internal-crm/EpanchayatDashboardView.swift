import SwiftUI

enum EPanchayatTab {
    case gmail
    case calendar
    case messages
}

struct EPanchayatDashboardView: View {
    let workspaceName: String

    @State private var selectedTab: EPanchayatTab = .gmail

    var body: some View {
        VStack(spacing: 0) {
            Group {
                switch selectedTab {
                case .gmail:
                    GmailView()

                case .calendar:
                    CalendarView()

                case .messages:
                    MessagesView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            Divider()

            HStack {
                tabButton(tab: .gmail, icon: "envelope.fill", title: "Gmail")

                Spacer()

                tabButton(tab: .calendar, icon: "calendar", title: "Calendar")

                Spacer()

                tabButton(tab: .messages, icon: "message.fill", title: "Messages")
            }
            .padding(.horizontal, 35)
            .padding(.vertical, 12)
            .background(Color(.systemBackground))
        }
    }

    private func tabButton(tab: EPanchayatTab, icon: String, title: String) -> some View {
        Button {
            selectedTab = tab
        } label: {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.title2)

                Text(title)
                    .font(.caption)
            }
            .foregroundColor(selectedTab == tab ? .blue : .gray)
        }
    }
}
