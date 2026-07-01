import SwiftUI

struct PrimaryButton: View {
    let title: String
    var isEnabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 17, weight: .semibold, design: .rounded))
                .foregroundStyle(TanColors.background)
                .frame(maxWidth: .infinity)
                .padding(.vertical, TanSpacing.sm)
                .background(isEnabled ? TanColors.primary : TanColors.primary.opacity(0.4))
                .clipShape(RoundedRectangle(cornerRadius: TanRadius.button))
        }
        .disabled(!isEnabled)
    }
}

struct ProgressDots: View {
    let total: Int
    let current: Int

    var body: some View {
        HStack(spacing: TanSpacing.xs) {
            ForEach(0..<total, id: \.self) { index in
                Capsule()
                    .fill(index == current ? TanColors.primary : TanColors.surface2)
                    .frame(width: index == current ? 24 : 8, height: 8)
                    .animation(.easeInOut(duration: 0.25), value: current)
            }
        }
    }
}

struct TanCard<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        content
            .padding(TanSpacing.sm)
            .background(TanColors.surface)
            .clipShape(RoundedRectangle(cornerRadius: TanRadius.card))
    }
}
