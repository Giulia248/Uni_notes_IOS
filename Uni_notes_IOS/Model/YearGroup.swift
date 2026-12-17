import Foundation

/// All the classes of one year of the degree.
struct YearGroup: Codable, Identifiable, Hashable {
    let year: AcademicYear
    let courses: [Course]

    var id: AcademicYear { year }
}
