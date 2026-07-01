import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                TanColors.background.ignoresSafeArea()
                VStack(spacing: TanSpacing.sm) {
                    Image(systemName: "sun.max.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(TanColors.primary)
                    Text("UV Dashboard")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundStyle(TanColors.textPrimary)
                    Text("Coming in Phase 2")
                        .font(.system(size: 15))
                        .foregroundStyle(TanColors.textSecondary)
                }
            }
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(TanColors.background, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}

#Preview {
    HomeView()
        .preferredColorScheme(.dark)
}
