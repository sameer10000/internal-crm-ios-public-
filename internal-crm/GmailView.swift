import SwiftUI

struct GmailView: View {
    @State private var connected = false
    @State private var loading = false
    @State private var loadingMore = false
    @State private var emails: [EmailMessage] = []
    @State private var nextPageToken: String? = nil
    @State private var showCompose = false

    var body: some View {
        VStack(spacing: 0) {
            if !connected {
                Spacer()

                Text("Connect Gmail")
                    .font(.title)
                    .bold()

                Button("Connect Gmail") {
                    EmailAPI.shared.connectGmail()
                }
                .buttonStyle(.borderedProminent)

                Spacer()
            } else {
                gmailHeader

                if loading && emails.isEmpty {
                    Spacer()
                    ProgressView()
                    Spacer()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 0) {
                            ForEach(emails) { email in
                                NavigationLink {
                                    EmailDetailView(email: email)
                                } label: {
                                    GmailRow(email: email)
                                }
                                .buttonStyle(.plain)
                                .onAppear {
                                    if email.id == emails.last?.id {
                                        Task {
                                            await loadMoreEmailsIfNeeded()
                                        }
                                    }
                                }

                                Divider()
                                    .padding(.leading, 68)
                            }

                            if loadingMore {
                                ProgressView()
                                    .padding()
                            }
                        }
                    }
                    .background(Color(.systemBackground))
                }
            }
        }
        .sheet(isPresented: $showCompose) {
            ComposeEmailView()
        }
        .task {
            await checkStatusAndLoad()
        }
    }

    private var gmailHeader: some View {
        HStack {
            Text("Inbox")
                .font(.title2)
                .bold()

            Spacer()

            Button {
                showCompose = true
            } label: {
                Image(systemName: "square.and.pencil")
                    .font(.title2)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
    }

    private func checkStatusAndLoad() async {
        do {
            connected = try await EmailAPI.shared.gmailStatus()

            if connected && emails.isEmpty {
                await loadFirstEmails()
            }
        } catch {
            print(error)
        }
    }

    private func loadFirstEmails() async {
        loading = true

        do {
            let response = try await EmailAPI.shared.fetchEmails()
            emails = response.emails
            nextPageToken = response.nextPageToken
        } catch {
            print(error)
        }

        loading = false
    }

    private func loadMoreEmailsIfNeeded() async {
        guard !loadingMore else { return }
        guard let token = nextPageToken else { return }

        loadingMore = true

        do {
            let response = try await EmailAPI.shared.fetchEmails(pageToken: token)
            emails.append(contentsOf: response.emails)
            nextPageToken = response.nextPageToken
        } catch {
            print(error)
        }

        loadingMore = false
    }
}

struct GmailRow: View {
    let email: EmailMessage

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Circle()
                .fill(Color.blue.opacity(0.15))
                .frame(width: 44, height: 44)
                .overlay(
                    Text(senderInitial)
                        .font(.headline)
                        .foregroundColor(.blue)
                )

            VStack(alignment: .leading, spacing: 5) {
                HStack {
                    Text(cleanSender)
                        .font(.headline)
                        .lineLimit(1)

                    Spacer()

                    Text(shortDate(email.date))
                        .font(.caption)
                        .foregroundColor(.gray)
                }

                Text(email.subject.isEmpty ? "(No Subject)" : email.subject)
                    .font(.subheadline)
                    .lineLimit(1)

                Text(email.snippet)
                    .font(.caption)
                    .foregroundColor(.gray)
                    .lineLimit(2)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }

    private var cleanSender: String {
        let value = email.from

        if let range = value.range(of: "<") {
            return String(value[..<range.lowerBound])
                .trimmingCharacters(in: .whitespaces)
        }

        return value
    }

    private var senderInitial: String {
        let sender = cleanSender.trimmingCharacters(in: .whitespaces)

        guard let first = sender.first else {
            return "?"
        }

        return String(first).uppercased()
    }

    private func shortDate(_ value: String) -> String {
        let input = DateFormatter()
        input.locale = Locale(identifier: "en_US_POSIX")
        input.dateFormat = "EEE, d MMM yyyy HH:mm:ss Z"

        if let date = input.date(from: value) {
            let output = DateFormatter()
            output.dateFormat = "MMM d"
            return output.string(from: date)
        }

        return ""
    }
}
