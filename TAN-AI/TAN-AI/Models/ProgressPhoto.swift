import Foundation
import SwiftData

@Model
final class ProgressPhoto {
    var date: Date
    var filename: String
    var uvIndexAtTime: Double
    var skinToneHex: String
    var sessionId: UUID?

    init(
        date: Date = .now,
        filename: String = "",
        uvIndexAtTime: Double = 0,
        skinToneHex: String = "#D4A574",
        sessionId: UUID? = nil
    ) {
        self.date = date
        self.filename = filename
        self.uvIndexAtTime = uvIndexAtTime
        self.skinToneHex = skinToneHex
        self.sessionId = sessionId
    }
}
