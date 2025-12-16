import Foundation
import Combine

final class DriveViewModel: ObservableObject {
    @Published var signal: TrafficLightSignal
    @Published var intersection: Intersection?

    private var countdownTimer: Timer?
    private var currentPhaseIndex: Int = 0

    private let phases: [TrafficLightPhase] = [.green, .yellow, .red]
    private let phaseDurations: [Int] = [30, 5, 25]  // Duration for green, yellow, red

    init() {
        self.signal = TrafficLightSignal(id: UUID(), intersectionName: "Main St & 5th", phase: .green, secondsRemaining: 30)
        self.intersection = Intersection(id: UUID(), name: "Main St & 5th", lat: 37.7749, lon: -122.4194, distanceMeters: 150)
        startCountdown()
    }

    // Start the countdown timer
    func startCountdown() {
        countdownTimer?.invalidate() // Invalidate any existing timer
        signal.secondsRemaining = phaseDurations[currentPhaseIndex]  // Set the initial phase duration

        countdownTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            self.updateTrafficLight()
        }
    }

    // Stop the countdown timer
    func stop() {
        countdownTimer?.invalidate()
    }

    // Update traffic light phase and countdown
    private func updateTrafficLight() {
        if signal.secondsRemaining > 0 {
            signal.secondsRemaining -= 1  // Decrease the countdown
        } else {
            currentPhaseIndex = (currentPhaseIndex + 1) % phases.count
            signal.phase = phases[currentPhaseIndex]  // Update to next phase
            signal.secondsRemaining = phaseDurations[currentPhaseIndex]  // Set the duration for the new phase
        }
        
        // Save snapshot for widget
        saveWidgetSnapshot()
    }
    
    // Save current state to UserDefaults for widget
    private func saveWidgetSnapshot() {
        guard let defaults = UserDefaults(suiteName: "group.easypost.TrafficVibe") else { return }
        
        // Create snapshot data matching WidgetSnapshotModel
        struct SnapshotData: Codable {
            let phase: String
            let secondsRemaining: Int
            let intersectionName: String
            let updatedAt: TimeInterval
        }
        
        let snapshot = SnapshotData(
            phase: signal.phase.rawValue,
            secondsRemaining: signal.secondsRemaining,
            intersectionName: intersection?.name ?? signal.intersectionName,
            updatedAt: Date().timeIntervalSince1970
        )
        
        if let data = try? JSONEncoder().encode(snapshot) {
            defaults.set(data, forKey: "trafficVibeWidgetSnapshot")
            defaults.synchronize()
        }
    }
}
