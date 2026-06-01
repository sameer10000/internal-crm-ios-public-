import SwiftUI
import SwiftData

struct CreateNoteView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var content = ""

    var body: some View {
        VStack(spacing: 20) {
            TextField("Note title", text: $title)
                .font(.title)
                .textFieldStyle(.roundedBorder)

            TextEditor(text: $content)
                .frame(height: 300)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray.opacity(0.4))
                )

            Button("Save Note") {
                let note = Note(title: title, content: content)
                modelContext.insert(note)
                dismiss()
            }
            .disabled(title.isEmpty || content.isEmpty)
            .buttonStyle(.borderedProminent)

            Spacer()
        }
        .padding()
        .navigationTitle("Create Note")
    }
}
