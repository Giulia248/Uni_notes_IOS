import Foundation

/// Everything the app shows: the classes of every year, with their lessons.
///
/// The content comes from `Resources/Library.json`. To add a class or a
/// lesson, edit that file and drop the PDF into `Resources/PDFs` — no Swift
/// code needs to change.
struct NotesLibrary: Codable, Hashable {
    let years: [YearGroup]

    static let empty = NotesLibrary(years: [])

    /// The classes of one year, or an empty array when that year has none yet.
    func courses(in year: AcademicYear) -> [Course] {
        years.first { $0.year == year }?.courses ?? []
    }

    /// Decodes the library and stamps each class with the year it was listed under.
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let decodedYears = try container.decode([YearGroup].self, forKey: .years)

        years = decodedYears.map { group in
            let courses = group.courses.map { course in
                var stamped = course
                stamped.year = group.year
                return stamped
            }
            return YearGroup(year: group.year, courses: courses)
        }
    }

    init(years: [YearGroup]) {
        self.years = years
    }
}
