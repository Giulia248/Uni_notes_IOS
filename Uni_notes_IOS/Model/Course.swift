import Foundation

/// A university class, with its lessons listed in the order they are taught.
struct Course: Codable, Identifiable, Hashable {
    /// Stable identifier, written in `Library.json`.
    let id: String

    let name: String

    /// The one-line detail shown under the class name on the home screen.
    let detail: String

    /// The longer text shown at the top of the class screen.
    let overview: String

    let lessons: [Lesson]

    /// The year this class belongs to. Filled in when the library is decoded,
    /// so a lesson screen can pick the right highlight colour.
    var year: AcademicYear = .first

    private enum CodingKeys: String, CodingKey {
        case id, name, detail, overview, lessons
    }
}
