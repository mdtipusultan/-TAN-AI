import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "sun.max.fill")
                }
                .tag(0)

            ScannerView()
                .tabItem {
                    Label("Scanner", systemImage: "camera.fill")
                }
                .tag(1)

            TimerView()
                .tabItem {
                    Label("Timer", systemImage: "timer")
                }
                .tag(2)

            ProgressTrackerView()
                .tabItem {
                    Label("Progress", systemImage: "chart.line.uptrend.xyaxis")
                }
                .tag(3)
        }
        .tint(TanColors.primary)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    MainTabView()
}
