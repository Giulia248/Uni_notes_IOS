import Foundation

/// Where a lesson sits inside its class. Carrying the class as well as the
/// lesson is what lets the lesson screen offer "previous" and "next".
struct LessonRoute: Hashable {
    let course: Course
    let index: Int

    var lesson: Lesson {
        course.lessons[index]
    }

    var previous: LessonRoute? {
        index > 0 ? LessonRoute(course: course, index: index - 1) : nil
    }

    var next: LessonRoute? {
        index < course.lessons.count - 1 ? LessonRoute(course: course, index: index + 1) : nil
    }
}
