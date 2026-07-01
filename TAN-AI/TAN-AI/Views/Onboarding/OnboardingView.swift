import SwiftUI
import SwiftData
import UIKit

struct OnboardingView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var step = 0
    @State private var skinType = 3
    @State private var tanGoal: TanGoal = .gradual
    @State private var locationService = LocationService()
    @State private var didComplete = false

    let onComplete: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            ProgressDots(total: 4, current: step)
                .padding(.top, TanSpacing.sm)

            TabView(selection: $step) {
                WelcomeView {
                    withAnimation { step = 1 }
                }
                .tag(0)

                SkinTypeQuizView(selectedType: $skinType) {
                    withAnimation { step = 2 }
                }
                .tag(1)

                TanGoalView(selectedGoal: $tanGoal) {
                    withAnimation { step = 3 }
                }
                .tag(2)

                LocationPermissionView(locationService: locationService) {
                    guard !didComplete else { return }
                    didComplete = true
                    saveProfile()
                    onComplete()
                }
                .tag(3)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut(duration: 0.3), value: step)
        }
        .background(TanColors.background)
    }

    private func saveProfile() {
        let swatch = FitzpatrickType.all.first { $0.id == skinType }?.swatchColor ?? Color(hex: "D4A574")
        let hex = swatch.toHex()

        let profile = UserProfile(
            skinType: skinType,
            undertone: "neutral",
            tanGoal: tanGoal.rawValue,
            skinHexColor: hex,
            onboardingComplete: true
        )
        modelContext.insert(profile)
        try? modelContext.save()
    }
}

private extension Color {
    func toHex() -> String {
        let uiColor = UIColor(self)
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        uiColor.getRed(&r, green: &g, blue: &b, alpha: &a)
        return String(format: "#%02X%02X%02X", Int(r * 255), Int(g * 255), Int(b * 255))
    }
}

#Preview {
    OnboardingView(onComplete: {})
        .modelContainer(for: UserProfile.self, inMemory: true)
}
