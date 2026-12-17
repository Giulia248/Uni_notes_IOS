import SwiftUI

/// One lesson in a class's index.
struct LessonRowView: View {
    let lesson: Lesson

    var body: some View {
        HStack(spacing: Theme.Spacing.medium) {
            VStack(alignment: .leading, spacing: Theme.Spacing.tiny) {
                Text(lesson.displayTitle)
                    .font(.body)
                    .foregroundStyle(Color(.ink))

                if !lesson.summary.isEmpty {
                    Text(lesson.summary)
                        .font(.footnote)
                        .foregroundStyle(Color(.inkSoft))
                }
            }
            .multilineTextAlignment(.leading)
            .frame(maxWidth: .infinity, alignment: .leading)

            Image(systemName: "chevron.right")
                .font(.footnote)
                .foregroundStyle(Color(.inkSoft))
                .accessibilityHidden(true)
        }
        .padding(.vertical, Theme.Spacing.medium)
        .frame(minHeight: Theme.minimumTapTarget)
        .contentShape(.rect)
    }
}

#Preview {
    LessonRowView(lesson: LibraryStore().library.courses(in: .first)[0].lessons[0])
        .padding()
}
