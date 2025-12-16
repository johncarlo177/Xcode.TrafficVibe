import SwiftUI

@main
struct TrafficVibeApp: App {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding: Bool = false
    
    var body: some Scene {
        WindowGroup {
            if hasCompletedOnboarding {
                MainTabView()  // Show the main app if onboarding is complete
            } else {
                OnboardingView()  // Show onboarding if it's the first launch
            }
        }
    }
}
