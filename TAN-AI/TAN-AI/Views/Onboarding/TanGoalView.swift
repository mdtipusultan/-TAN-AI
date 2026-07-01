import SwiftUI

struct TanGoalView: View {
    @Binding var selectedGoal: TanGoal
    let onContinue: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: TanSpacing.sm) {
            VStack(alignment: .leading, spacing: TanSpacing.xs) {
                Text("What's your tanning goal?")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(TanColors.textPrimary)

                Text("We'll personalize your routine based on your goal.")
                    .font(.system(size: 15))
                    .foregroundStyle(TanColors.textSecondary)
            }

            Spacer()

            VStack(spacing: TanSpacing.sm) {
                ForEach(TanGoal.allCases) { goal in
                    Button {
                        selectedGoal = goal
                    } label: {
                        HStack(spacing: TanSpacing.sm) {
                            Image(systemName: goal.icon)
                                .font(.system(size: 28))
                                .foregroundStyle(TanColors.primary)
                                .frame(width: 48)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(goal.title)
                                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                                    .foregroundStyle(TanColors.textPrimary)
                                Text(goal.subtitle)
                                    .font(.system(size: 13))
                                    .foregroundStyle(TanColors.textSecondary)
                                    .multilineTextAlignment(.leading)
                            }

                            Spacer()

                            if selectedGoal == goal {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(TanColors.primary)
                            }
                        }
                        .padding(TanSpacing.sm)
                        .background(
                            selectedGoal == goal ? TanColors.surface2 : TanColors.surface
                        )
                        .clipShape(RoundedRectangle(cornerRadius: TanRadius.card))
                        .overlay(
                            RoundedRectangle(cornerRadius: TanRadius.card)
                                .strokeBorder(
                                    selectedGoal == goal ? TanColors.primary : .clear,
                                    lineWidth: 2
                                )
                        )
                    }
                }
            }

            Spacer()

            PrimaryButton(title: "Continue", action: onContinue)
        }
        .padding(TanSpacing.md)
    }
}

#Preview {
    ZStack {
        TanColors.background.ignoresSafeArea()
        TanGoalView(selectedGoal: .constant(.gradual), onContinue: {})
    }
}
