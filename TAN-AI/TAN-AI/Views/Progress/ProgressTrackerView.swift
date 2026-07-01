import SwiftUI

struct ProgressTrackerView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                TanColors.background.ignoresSafeArea()
                VStack(spacing: TanSpacing.sm) {
                    Image(systemName: "chart.line.uptrend.xyaxis")
                        .font(.system(size: 48))
                        .foregroundStyle(TanColors.primary)
                    Text("Progress Tracker")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundStyle(TanColors.textPrimary)
                    Text("Coming in Phase 4")
                        .font(.system(size: 15))
                        .foregroundStyle(TanColors.textSecondary)
                }
            }
            .navigationTitle("Progress")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(TanColors.background, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}

#Preview {
    ProgressTrackerView()
        .preferredColorScheme(.dark)
}
