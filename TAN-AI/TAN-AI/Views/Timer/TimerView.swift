import SwiftUI

struct TimerView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                TanColors.background.ignoresSafeArea()
                VStack(spacing: TanSpacing.sm) {
                    Image(systemName: "timer")
                        .font(.system(size: 48))
                        .foregroundStyle(TanColors.primary)
                    Text("Tanning Timer")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundStyle(TanColors.textPrimary)
                    Text("Coming in Phase 2")
                        .font(.system(size: 15))
                        .foregroundStyle(TanColors.textSecondary)
                }
            }
            .navigationTitle("Timer")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(TanColors.background, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}

#Preview {
    TimerView()
        .preferredColorScheme(.dark)
}
