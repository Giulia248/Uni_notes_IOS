import SwiftUI

/// The squared-paper background used behind every screen, like the website.
struct PaperBackground: View {
    var body: some View {
        Canvas { context, size in
            var lines = Path()

            var x: CGFloat = 0
            while x <= size.width {
                lines.move(to: CGPoint(x: x, y: 0))
                lines.addLine(to: CGPoint(x: x, y: size.height))
                x += Theme.gridSize
            }

            var y: CGFloat = 0
            while y <= size.height {
                lines.move(to: CGPoint(x: 0, y: y))
                lines.addLine(to: CGPoint(x: size.width, y: y))
                y += Theme.gridSize
            }

            context.stroke(lines, with: .color(Color(.gridLine)), lineWidth: 1)
        }
        .background(Color(.paper))
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }
}

#Preview {
    PaperBackground()
}
