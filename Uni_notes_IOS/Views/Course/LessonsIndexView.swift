import SwiftUI

/// The numbered list of lessons for a class.
struct LessonsIndexView: View {
    let course: Course

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.medium) {
            Text("Lessons index")
                .font(.title3)
                .fontDesign(.serif)
                .bold()
                .accessibilityAddTraits(.isHeader)

            VStack(spacing: 0) {
                HorizontalRule()

                if course.lessons.isEmpty {
                    Text("No notes for this class yet.")
                        .font(.subheadline)
                        .foregroundStyle(Color(.inkSoft))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.vertical, Theme.Spacing.regular)

                    HorizontalRule()
                } else {
                    ForEach(Array(course.lessons.enumerated()), id: \.element.id) { index, lesson in
                        NavigationLink(value: LessonRoute(course: course, index: index)) {
                            LessonRowView(lesson: lesson)
                        }
                        .buttonStyle(.plain)

                        HorizontalRule()
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        LessonsIndexView(course: LibraryStore().library.courses(in: .first)[0])
            .padding()
    }
}
