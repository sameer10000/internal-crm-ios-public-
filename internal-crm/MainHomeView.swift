import SwiftUI
import SwiftData

enum AppMode {
    case panchayat
    case epanchayat
    case notes
}

struct MainHomeView: View {
    @State private var selectedMode: AppMode = .notes
    @Query(sort: \Note.createdAt, order: .reverse) private var notes: [Note]
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        NavigationStack {
            HStack {
                Menu {
                    Button("Panchayat") {
                        selectedMode = .panchayat
                    }

                    Button("ePanchayat") {
                        selectedMode = .epanchayat
                    }

                    Button("Notes") {
                        selectedMode = .notes
                    }

                } label: {
                    Label("Switch Mode", systemImage: "line.3.horizontal")
                        .font(.headline)
                }

                Spacer()
            }

                if selectedMode == .panchayat {
                    PanchayatView()
                } else if selectedMode == .epanchayat {
                    EPanchayatView()
                } else {
                    NotesHomeView()
                }

                Spacer()
            }
            .padding()
        }
    }

struct WelcomeModeView: View {
    let title: String

    var body: some View {
        VStack {
            Spacer()

            Text(title)
                .font(.largeTitle)
                .bold()
                .multilineTextAlignment(.center)

            Spacer()
        }
        .frame(maxWidth: .infinity)
    }
}

