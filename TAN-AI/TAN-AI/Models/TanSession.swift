import Foundation
import SwiftData

@Model
final class TanSession {
    var date: Date
    var duration: Int
    var uvIndex: Double
    var skinTypeAtTime: Int
    var notes: String

    init(
        date: Date = .now,
        duration: Int = 0,
        uvIndex: Double = 0,
        skinTypeAtTime: Int = 3,
        notes: String = ""
    ) {
        self.date = date
        self.duration = duration
        self.uvIndex = uvIndex
        self.skinTypeAtTime = skinTypeAtTime
        self.notes = notes
    }
}
