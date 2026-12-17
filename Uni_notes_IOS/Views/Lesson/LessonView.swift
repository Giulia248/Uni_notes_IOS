import PDFKit
import SwiftUI

/// One set of notes: the title, the short description and the PDF itself,
/// like a note page on the website. Previous and next lessons sit in the
/// bottom bar, and the PDF can be shared or opened in another app.
struct LessonView: View {
    let route: LessonRoute

    @State private var document: PDFDocument?
    @State private var loadFailed = false

    private var lesson: Lesson { route.lesson }

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.regular) {
            LessonHeaderView(lesson: lesson, highlight: route.course.year.highlight)

            LessonPDFCard(document: document, loadFailed: loadFailed)
        }
        .padding(.horizontal, Theme.Spacing.regular)
        .padding(.bottom, Theme.Spacing.small)
        .background { PaperBackground() }
        .navigationTitle(lesson.displayTitle)
        .toolbarTitleDisplayMode(.inline)
        .toolbar { toolbarContent }
        .task(id: lesson.id) {
            loadDocument()
        }
    }

    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .primaryAction) {
            if let url = lesson.pdfURL() {
                ShareLink(item: url) {
                    Label("Share notes", systemImage: "square.and.arrow.up")
                }
            }
        }

        ToolbarItemGroup(placement: .bottomBar) {
            if let previous = route.previous {
                NavigationLink(value: previous) {
                    Label("Previous lesson", systemImage: "chevron.left")
                }
            }

            Spacer()

            if let next = route.next {
                NavigationLink(value: next) {
                    Label("Next lesson", systemImage: "chevron.right")
                }
            }
        }
    }

    /// Opens the PDF that belongs to this lesson.
    private func loadDocument() {
        guard let url = lesson.pdfURL() else {
            document = nil
            loadFailed = true
            return
        }

        document = PDFDocument(url: url)
        loadFailed = document == nil
    }
}

#Preview {
    NavigationStack {
        LessonView(route: LessonRoute(course: LibraryStore().library.courses(in: .first)[0], index: 0))
    }
}
