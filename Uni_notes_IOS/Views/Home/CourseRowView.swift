import SwiftUI

/// One class in the home list: its name, its detail and how many notes it has.
/// The coloured bar on the left shows which year the class belongs to.
struct CourseRowView: View {
    let course: Course

    var body: some View {
        HStack(spacing: Theme.Spacing.medium) {
            RoundedRectangle(cornerRadius: 2)
                .fill(course.year.highlight)
                .frame(width: 4)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: Theme.Spacing.tiny) {
                Text(course.name)
                    .font(.title3)
                    .fontDesign(.serif)
                    .bold()
                    .foregroundStyle(Color(.ink))

                Text(course.detail)
                    .font(.subheadline)
                    .foregroundStyle(Color(.inkSoft))

                Text("^[\(course.lessons.count) note](inflect: true)")
                    .font(.footnote)
                    .foregroundStyle(Color(.inkSoft))
            }
            .multilineTextAlignment(.leading)
            .frame(maxWidth: .infinity, alignment: .leading)

            Image(systemName: "chevron.right")
                .font(.footnote)
                .foregroundStyle(Color(.inkSoft))
                .accessibilityHidden(true)
        }
        .padding(.vertical, Theme.Spacing.regular)
        .frame(minHeight: Theme.minimumTapTarget)
        .contentShape(.rect)
    }
}

#Preview {
    NavigationStack {
        CourseRowView(course: LibraryStore().library.courses(in: .first)[0])
            .padding()
    }
}
