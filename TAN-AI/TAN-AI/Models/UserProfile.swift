import Foundation
import SwiftData

@Model
final class UserProfile {
    var skinType: Int
    var undertone: String
    var tanGoal: String
    var skinHexColor: String
    var isPremium: Bool
    var onboardingComplete: Bool
    var tempUnit: String
    var flipReminderEnabled: Bool
    var spfReminderEnabled: Bool

    init(
        skinType: Int = 3,
        undertone: String = "neutral",
        tanGoal: String = "gradual",
        skinHexColor: String = "#D4A574",
        isPremium: Bool = false,
        onboardingComplete: Bool = false,
        tempUnit: String = "F",
        flipReminderEnabled: Bool = true,
        spfReminderEnabled: Bool = true
    ) {
        self.skinType = skinType
        self.undertone = undertone
        self.tanGoal = tanGoal
        self.skinHexColor = skinHexColor
        self.isPremium = isPremium
        self.onboardingComplete = onboardingComplete
        self.tempUnit = tempUnit
        self.flipReminderEnabled = flipReminderEnabled
        self.spfReminderEnabled = spfReminderEnabled
    }
}
