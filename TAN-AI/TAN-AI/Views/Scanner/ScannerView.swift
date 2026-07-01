import SwiftUI

struct ScannerView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                TanColors.background.ignoresSafeArea()
                VStack(spacing: TanSpacing.sm) {
                    Image(systemName: "camera.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(TanColors.primary)
                    Text("Skin Scanner")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundStyle(TanColors.textPrimary)
                    Text("Coming in Phase 3")
                        .font(.system(size: 15))
                        .foregroundStyle(TanColors.textSecondary)
                }
            }
            .navigationTitle("Scanner")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(TanColors.background, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}

#Preview {
    ScannerView()
        .preferredColorScheme(.dark)
}
