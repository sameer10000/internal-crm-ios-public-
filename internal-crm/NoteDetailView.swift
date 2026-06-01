import SwiftUI

struct NoteDetailView: View {
    let note: Note

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(note.title)
                .font(.largeTitle)
                .bold()

            Text(note.createdAt.formatted())
                .font(.caption)
                .foregroundColor(.gray)

            Text(note.content)
                .font(.body)

            Spacer()
        }
        .padding()
        .navigationTitle("Note")
    }
}
