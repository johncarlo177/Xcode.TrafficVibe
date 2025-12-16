import Foundation

struct WidgetSnapshotModel: Codable {
    let phase: String
    let secondsRemaining: Int
    let intersectionName: String
    let updatedAt: TimeInterval
    
    var phaseEnum: TrafficLightPhase {
        TrafficLightPhase(rawValue: phase) ?? .red
    }
    
    var updatedDate: Date {
        Date(timeIntervalSince1970: updatedAt)
    }
}

