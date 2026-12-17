import SwiftUI

/// The thin line that separates the classes in a list, as on the website.
struct HorizontalRule: View {
    var body: some View {
        Rectangle()
            .fill(Color(.rule))
            .frame(height: 1)
            .accessibilityHidden(true)
    }
}

#Preview {
    HorizontalRule()
}
