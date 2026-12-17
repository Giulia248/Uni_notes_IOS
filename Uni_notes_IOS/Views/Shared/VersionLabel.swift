import SwiftUI

/// The small version number in the corner, like the one `js/version.js`
/// adds to every page of the website. The number comes from the app's
/// `MARKETING_VERSION` build setting, so there is only one place to change it.
struct VersionLabel: View {
    var body: some View {
        Text(verbatim: "v\(AppVersion.current)")
            .font(.footnote)
            .monospacedDigit()
            .foregroundStyle(Color(.inkSoft))
            .accessibilityLabel("Version \(AppVersion.current)")
    }
}

#Preview {
    VersionLabel()
}
