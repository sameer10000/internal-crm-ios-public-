
import SwiftUI

enum PanchayatTab {
    case gmail
    case calendar
    case messages
}

struct PanchayatView: View {

    @State private var selectedTab: PanchayatTab = .gmail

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

            Divider()

            HStack {

                tabButton(
                    image: "envelope.fill",
                    tab: .gmail
                )

                Spacer()

                tabButton(
                    image: "calendar",
                    tab: .calendar
                )

                Spacer()

                tabButton(
                    image: "message.fill",
                    tab: .messages
                )
            }
            .padding()
            .background(.ultraThinMaterial)
        }
    }

    @ViewBuilder
    func tabButton(
        image: String,
        tab: PanchayatTab
    ) -> some View {

        Button {

            selectedTab = tab

        } label: {

            Image(systemName: image)
                .font(.system(size: 24))
                .foregroundColor(
                    selectedTab == tab
                    ? .blue
                    : .gray
                )
        }
    }
}
