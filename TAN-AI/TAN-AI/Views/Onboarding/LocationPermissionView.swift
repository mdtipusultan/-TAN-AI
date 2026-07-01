import SwiftUI
import CoreLocation

struct LocationPermissionView: View {
    let locationService: LocationService
    let onComplete: () -> Void

    private var isAuthorized: Bool {
        switch locationService.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            return true
        default:
            return false
        }
    }

    var body: some View {
        VStack(spacing: TanSpacing.md) {
            Spacer()

            ZStack {
                Circle()
                    .fill(TanColors.primary.opacity(0.15))
                    .frame(width: 120, height: 120)
                Image(systemName: "location.fill")
                    .font(.system(size: 48))
                    .foregroundStyle(TanColors.primary)
            }

            VStack(spacing: TanSpacing.xs) {
                Text("Enable Location")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(TanColors.textPrimary)

                Text("Tan AI uses your location to provide accurate UV index data and personalized tanning recommendations for your area.")
                    .font(.system(size: 15))
                    .foregroundStyle(TanColors.textSecondary)
                    .multilineTextAlignment(.center)
            }

            Spacer()

            VStack(spacing: TanSpacing.xs) {
                if !isAuthorized {
                    PrimaryButton(title: "Allow Location Access") {
                        locationService.requestPermission()
                    }
                }

                PrimaryButton(title: isAuthorized ? "Start Glowing ☀️" : "Continue Without Location") {
                    onComplete()
                }
            }
        }
        .padding(TanSpacing.md)
        .onChange(of: locationService.authorizationStatus) { _, newStatus in
            if newStatus == .authorizedWhenInUse || newStatus == .authorizedAlways {
                onComplete()
            }
        }
    }
}

#Preview {
    ZStack {
        TanColors.background.ignoresSafeArea()
        LocationPermissionView(locationService: LocationService(), onComplete: {})
    }
}
