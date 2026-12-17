import SwiftUI

/// The title and short description above a set of notes.
struct LessonHeaderView: View {
    let lesson: Lesson
    let highlight: Color

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.small) {
            HighlightedTitle(text: lesson.title, highlight: highlight)

            if !lesson.summary.isEmpty {
                Text(lesson.summary)
                    .font(.subheadline)
                    .foregroundStyle(Color(.inkSoft))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, Theme.Spacing.small)
    }
}

#Preview {
    LessonHeaderView(
        lesson: LibraryStore().library.courses(in: .first)[0].lessons[0],
        highlight: AcademicYear.first.highlight
    )
    .padding()
}
