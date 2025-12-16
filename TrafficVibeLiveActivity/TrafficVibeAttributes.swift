import ActivityKit
import Foundation

struct TrafficVibeAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var intersectionName: String
        var phaseRaw: String
        var secondsRemaining: Int
        var updatedAt: Date
    }

    // no fixed attributes needed for now
    init() {}
}
