import SwiftUI

/// The sizes the whole app shares, so every screen keeps the same rhythm.
/// They mirror the spacing scale of the Uni notes website.
enum Theme {
    enum Spacing {
        static let tiny: CGFloat = 4
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let regular: CGFloat = 16
        static let large: CGFloat = 24
        static let xLarge: CGFloat = 32
        static let huge: CGFloat = 48
    }

    /// The side of one square of the paper grid in the background.
    static let gridSize: CGFloat = 28

    static let cornerRadius: CGFloat = 12

    /// Apple's minimum comfortable tap target.
    static let minimumTapTarget: CGFloat = 44

    /// Keeps text readable on iPad and Mac, where the window can be very wide.
    static let readableWidth: CGFloat = 720

    /// Wide enough for the three year columns to sit side by side on iPad.
    static let homeWidth: CGFloat = 1000

    /// The width a year column needs before the three columns sit side by side.
    static let yearColumnMinimumWidth: CGFloat = 260
}
