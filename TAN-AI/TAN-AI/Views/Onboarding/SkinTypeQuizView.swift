import SwiftUI

struct SkinTypeQuizView: View {
    @Binding var selectedType: Int
    let onContinue: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: TanSpacing.sm) {
            VStack(alignment: .leading, spacing: TanSpacing.xs) {
                Text("What's your skin type?")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(TanColors.textPrimary)

                Text("Select the Fitzpatrick type that best describes your skin.")
                    .font(.system(size: 15))
                    .foregroundStyle(TanColors.textSecondary)
            }

            ScrollView {
                VStack(spacing: TanSpacing.xs) {
                    ForEach(FitzpatrickType.all) { type in
                        Button {
                            selectedType = type.id
                        } label: {
                            HStack(spacing: TanSpacing.sm) {
                                Circle()
                                    .fill(type.swatchColor)
                                    .frame(width: 44, height: 44)
                                    .overlay(
                                        Circle()
                                            .strokeBorder(
                                                selectedType == type.id ? TanColors.primary : .clear,
                                                lineWidth: 3
                                            )
                                    )

                                VStack(alignment: .leading, spacing: 2) {
                                    Text(type.name)
                                        .font(.system(size: 17, weight: .semibold, design: .rounded))
                                        .foregroundStyle(TanColors.textPrimary)
                                    Text(type.description)
                                        .font(.system(size: 13))
                                        .foregroundStyle(TanColors.textSecondary)
                                        .multilineTextAlignment(.leading)
                                }

                                Spacer()

                                if selectedType == type.id {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(TanColors.primary)
                                }
                            }
                            .padding(TanSpacing.sm)
                            .background(
                                selectedType == type.id
                                    ? TanColors.surface2
                                    : TanColors.surface
                            )
                            .clipShape(RoundedRectangle(cornerRadius: TanRadius.button))
                        }
                    }
                }
            }

            PrimaryButton(title: "Continue", action: onContinue)
        }
        .padding(TanSpacing.md)
    }
}

#Preview {
    ZStack {
        TanColors.background.ignoresSafeArea()
        SkinTypeQuizView(selectedType: .constant(3), onContinue: {})
    }
}
