import SwiftUI

/// A year of the degree. The home screen shows one column per year,
/// and each year has its own highlight colour, matching the website.
enum AcademicYear: Int, Codable, CaseIterable, Identifiable, Hashable {
    case first = 1
    case second = 2
    case third = 3

    var id: Int { rawValue }

    /// The colour used to highlight titles belonging to this year.
    var highlight: Color {
        switch self {
        case .first: Color(.yearOne)
        case .second: Color(.yearTwo)
        case .third: Color(.yearThree)
        }
    }
}
