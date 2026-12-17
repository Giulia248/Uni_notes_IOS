import SwiftUI

/// One year of the degree and the classes listed under it.
struct YearColumnView: View {
    let year: AcademicYear
    let courses: [Course]

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.medium) {
            Text("Year \(year.rawValue)")
                .font(.title2)
                .fontDesign(.serif)
                .bold()
                .accessibilityAddTraits(.isHeader)

            VStack(spacing: 0) {
                HorizontalRule()

                if courses.isEmpty {
                    Text("No classes yet.")
                        .font(.subheadline)
                        .foregroundStyle(Color(.inkSoft))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.vertical, Theme.Spacing.regular)
                    HorizontalRule()
                } else {
                    ForEach(courses) { course in
                        NavigationLink(value: course) {
                            CourseRowView(course: course)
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
        YearColumnView(year: .first, courses: LibraryStore().library.courses(in: .first))
            .padding()
    }
}
