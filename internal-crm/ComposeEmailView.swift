import SwiftUI

struct ComposeEmailView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var to = ""
    @State private var subject = ""
    @State private var body2 = ""
    @State private var sending = false
    @State private var errorMessage = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Email") {
                    TextField("To", text: $to)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)

                    TextField("Subject", text: $subject)

                    TextEditor(text: $body2)
                        .frame(height: 220)
                }

                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                }

                Button {
                    Task {
                        await send()
                    }
                } label: {
                    if sending {
                        ProgressView()
                    } else {
                        Text("Send Email")
                    }
                }
                .disabled(to.isEmpty || subject.isEmpty || body2.isEmpty || sending)
            }
            .navigationTitle("Compose")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }

    private func send() async {
        sending = true
        errorMessage = ""

        do {
            try await EmailAPI.shared.sendEmail(
                to: to,
                subject: subject,
                body: body2
            )
            dismiss()
        } catch {
            errorMessage = "Failed to send email"
        }

        sending = false
    }
}
