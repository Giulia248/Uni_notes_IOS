import SwiftUI

/// The three years side by side when there is room, stacked when there is not —
/// the same behaviour as the website's three-column grid.
struct YearColumnsView: View {
    let library: NotesLibrary

    private var columns: [GridItem] {
        [GridItem(.adaptive(minimum: Theme.yearColumnMinimumWidth), spacing: Theme.Spacing.xLarge, alignment: .topLeading)]
    }

    var body: some View {
        LazyVGrid(columns: columns, alignment: .leading, spacing: Theme.Spacing.huge) {
            ForEach(AcademicYear.allCases) { year in
                YearColumnView(year: year, courses: library.courses(in: year))
            }
        }
    }
}

#Preview {
    YearColumnsView(library: LibraryStore().library)
        .padding()
}
