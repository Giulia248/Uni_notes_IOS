import PDFKit
import SwiftUI

/// The framed area that holds the PDF, with a message in its place
/// when the file is missing or cannot be opened.
struct LessonPDFCard: View {
    let document: PDFDocument?
    let loadFailed: Bool

    var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.pdfCard))
            .clipShape(.rect(cornerRadius: Theme.cornerRadius))
            .overlay {
                RoundedRectangle(cornerRadius: Theme.cornerRadius)
                    .stroke(Color(.rule), lineWidth: 1)
            }
    }

    @ViewBuilder
    private var content: some View {
        if let document {
            PDFDocumentView(document: document)
        } else if loadFailed {
            ContentUnavailableView(
                "Notes not found",
                systemImage: "doc.questionmark",
                description: Text("The PDF for this lesson is not in the app.")
            )
        } else {
            ProgressView()
                .controlSize(.large)
        }
    }
}

#Preview {
    LessonPDFCard(document: nil, loadFailed: true)
        .padding()
}
