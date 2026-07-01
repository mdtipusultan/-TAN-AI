import SwiftUI
import SwiftData

struct RootView: View {
    @Query private var profiles: [UserProfile]
    @State private var showOnboarding: Bool?

    var body: some View {
        Group {
            if let showOnboarding {
                if showOnboarding {
                    OnboardingView {
                        withAnimation {
                            self.showOnboarding = false
                        }
                    }
                    .transition(.opacity)
                } else {
                    MainTabView()
                        .transition(.opacity)
                }
            } else {
                ZStack {
                    TanColors.background.ignoresSafeArea()
                    ProgressView()
                        .tint(TanColors.primary)
                }
            }
        }
        .animation(.easeInOut(duration: 0.35), value: showOnboarding)
        .onAppear {
            if showOnboarding == nil {
                showOnboarding = profiles.first?.onboardingComplete != true
            }
        }
        .onChange(of: profiles) { _, newProfiles in
            if newProfiles.first?.onboardingComplete == true {
                showOnboarding = false
            }
        }
    }
}

#Preview {
    RootView()
        .modelContainer(for: UserProfile.self, inMemory: true)
}
