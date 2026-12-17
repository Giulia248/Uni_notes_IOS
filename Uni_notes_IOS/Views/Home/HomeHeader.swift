import SwiftUI

/// The icon, title and one-line intro at the top of the home screen.
struct HomeHeader: View {
    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.regular) {
            Image(.siteIcon)
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .accessibilityHidden(true)

            Text("Uni notes")
                .font(.largeTitle)
                .fontDesign(.serif)
                .bold()
                .accessibilityAddTraits(.isHeader)

            Text("Choose a class to open its notes.")
                .font(.body)
                .fontDesign(.serif)
                .foregroundStyle(Color(.inkSoft))
        }
        .padding(.top, Theme.Spacing.large)
    }
}

#Preview {
    HomeHeader()
        .padding()
}
