import SwiftUI

/// A class: its description and the index of its lessons,
/// like the class page on the website.
struct CourseView: View {
    let course: Course

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Theme.Spacing.large) {
                HighlightedTitle(text: course.name, highlight: course.year.highlight)

                Text(course.detail)
                    .font(.subheadline)
                    .foregroundStyle(Color(.inkSoft))

                Text(course.overview)
                    .font(.body)
                    .fontDesign(.serif)
                    .foregroundStyle(Color(.inkSoft))

                LessonsIndexView(course: course)
                    .padding(.top, Theme.Spacing.medium)
            }
            .padding(.horizontal, Theme.Spacing.regular)
            .padding(.vertical, Theme.Spacing.large)
            .frame(maxWidth: Theme.readableWidth, alignment: .leading)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background { PaperBackground() }
        .navigationTitle(course.name)
        .toolbarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        CourseView(course: LibraryStore().library.courses(in: .first)[0])
    }
}
