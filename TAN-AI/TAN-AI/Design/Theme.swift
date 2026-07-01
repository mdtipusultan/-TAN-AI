import SwiftUI

enum TanColors {
    static let primary = Color(hex: "F59E0B")
    static let background = Color(hex: "0F0F0F")
    static let surface = Color(hex: "1C1C1E")
    static let surface2 = Color(hex: "2C2C2E")
    static let textPrimary = Color.white
    static let textSecondary = Color(hex: "A1A1AA")

    static func uvColor(for index: Double) -> Color {
        switch index {
        case ..<3: return Color(hex: "4ADE80")
        case ..<6: return Color(hex: "FACC15")
        case ..<8: return Color(hex: "FB923C")
        case ..<11: return Color(hex: "EF4444")
        default: return Color(hex: "A855F7")
        }
    }

    static func uvLabel(for index: Double) -> String {
        switch index {
        case ..<3: return "Low"
        case ..<6: return "Moderate"
        case ..<8: return "High"
        case ..<11: return "Very High"
        default: return "Extreme"
        }
    }
}

enum TanSpacing {
    static let xs: CGFloat = 8
    static let sm: CGFloat = 16
    static let md: CGFloat = 24
    static let lg: CGFloat = 32
}

enum TanRadius {
    static let card: CGFloat = 20
    static let button: CGFloat = 14
    static let chip: CGFloat = 10
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b: Double
        switch hex.count {
        case 6:
            r = Double((int >> 16) & 0xFF) / 255
            g = Double((int >> 8) & 0xFF) / 255
            b = Double(int & 0xFF) / 255
        default:
            r = 1; g = 1; b = 1
        }
        self.init(red: r, green: g, blue: b)
    }
}

struct FitzpatrickType: Identifiable {
    let id: Int
    let name: String
    let description: String
    let swatchColor: Color

    static let all: [FitzpatrickType] = [
        FitzpatrickType(id: 1, name: "Type I", description: "Very fair, always burns, never tans", swatchColor: Color(hex: "FDEBD0")),
        FitzpatrickType(id: 2, name: "Type II", description: "Fair, usually burns, tans minimally", swatchColor: Color(hex: "F5CBA7")),
        FitzpatrickType(id: 3, name: "Type III", description: "Medium, sometimes burns, tans gradually", swatchColor: Color(hex: "D4A574")),
        FitzpatrickType(id: 4, name: "Type IV", description: "Olive, rarely burns, tans easily", swatchColor: Color(hex: "A67C52")),
        FitzpatrickType(id: 5, name: "Type V", description: "Brown, very rarely burns", swatchColor: Color(hex: "6B4423")),
        FitzpatrickType(id: 6, name: "Type VI", description: "Dark brown to black, never burns", swatchColor: Color(hex: "3D2314"))
    ]
}

enum TanGoal: String, CaseIterable, Identifiable {
    case gradual
    case deep

    var id: String { rawValue }

    var title: String {
        switch self {
        case .gradual: return "Gradual Glow"
        case .deep: return "Deep Bronze"
        }
    }

    var subtitle: String {
        switch self {
        case .gradual: return "Build a natural, even tan over time"
        case .deep: return "Achieve a rich, golden bronze faster"
        }
    }

    var icon: String {
        switch self {
        case .gradual: return "sun.haze"
        case .deep: return "sun.max.fill"
        }
    }
}
