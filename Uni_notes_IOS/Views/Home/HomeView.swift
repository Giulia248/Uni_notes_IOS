import SwiftUI

/// The first screen: every class, grouped in one column per year,
/// the same way the website's home page lists them.
struct HomeView: View {
    @Environment(LibraryStore.self) private var store

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Theme.Spacing.huge) {
                    HomeHeader()
                    content
                    VersionLabel()
                        .frame(maxWidth: .infinity, alignment: .trailing)
                }
                .padding(.horizontal, Theme.Spacing.regular)
                .padding(.bottom, Theme.Spacing.huge)
                .frame(maxWidth: Theme.homeWidth, alignment: .leading)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .background { PaperBackground() }
            .navigationTitle("Uni notes")
            .toolbarTitleDisplayMode(.inline)
            .navigationDestination(for: Course.self) { course in
                CourseView(course: course)
            }
            .navigationDestination(for: LessonRoute.self) { route in
                LessonView(route: route)
            }
        }
        .tint(Color(.ink))
    }

    @ViewBuilder
    private var content: some View {
        if let reason = store.loadFailureReason {
            ContentUnavailableView(
                "Notes unavailable",
                systemImage: "exclamationmark.triangle",
                description: Text(reason)
            )
            .frame(maxWidth: .infinity)
        } else {
            YearColumnsView(library: store.library)
        }
    }
}

#Preview {
    HomeView()
        .environment(LibraryStore())
}
