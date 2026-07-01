import SwiftUI

struct WelcomeView: View {
    let onContinue: () -> Void

    var body: some View {
        VStack(spacing: TanSpacing.md) {
            Spacer()

            ZStack {
                Circle()
                    .fill(TanColors.primary.opacity(0.15))
                    .frame(width: 140, height: 140)
                Image(systemName: "sun.max.fill")
                    .font(.system(size: 64))
                    .foregroundStyle(TanColors.primary)
                    .symbolEffect(.pulse, options: .repeating)
            }

            VStack(spacing: TanSpacing.xs) {
                Text("Tan AI")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundStyle(TanColors.textPrimary)

                Text("Your smart tanning assistant.\nGlow safely, tan beautifully.")
                    .font(.system(size: 17))
                    .foregroundStyle(TanColors.textSecondary)
                    .multilineTextAlignment(.center)
            }

            Spacer()

            PrimaryButton(title: "Get Started", action: onContinue)
        }
        .padding(TanSpacing.md)
    }
}

#Preview {
    ZStack {
        TanColors.background.ignoresSafeArea()
        WelcomeView(onContinue: {})
    }
}
