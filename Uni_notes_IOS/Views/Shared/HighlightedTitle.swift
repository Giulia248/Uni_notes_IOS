import SwiftUI

/// A title with a marker-pen stroke behind it, in the colour of its year.
/// On the website the stroke is drawn with a CSS gradient; here it is a
/// rectangle sitting behind the last part of the line.
struct HighlightedTitle: View {
    let text: String
    let highlight: Color

    @ScaledMetric(relativeTo: .largeTitle) private var strokeHeight: CGFloat = 16
    @ScaledMetric(relativeTo: .largeTitle) private var strokeInset: CGFloat = 4

    var body: some View {
        Text(text)
            .font(.largeTitle)
            .fontDesign(.serif)
            .bold()
            .background(alignment: .bottomLeading) {
                Rectangle()
                    .fill(highlight)
                    .frame(height: strokeHeight)
                    .offset(y: -strokeInset)
            }
            .accessibilityAddTraits(.isHeader)
    }
}

#Preview {
    HighlightedTitle(text: "Segnali digitali, codifica e spettro", highlight: AcademicYear.first.highlight)
        .padding()
}
