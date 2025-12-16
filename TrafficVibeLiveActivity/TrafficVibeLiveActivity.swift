import ActivityKit
import WidgetKit
import SwiftUI

struct TrafficVibeLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: TrafficVibeAttributes.self) { context in
            // Lock Screen
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Circle().fill(color(for: context.state.phaseRaw)).frame(width: 10, height: 10)
                    Text(shortPhase(context.state.phaseRaw))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                }

                Text("\(context.state.secondsRemaining)s")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .foregroundStyle(color(for: context.state.phaseRaw))

                Text(context.state.intersectionName)
                    .font(.headline)
                    .lineLimit(1)

                Text("Updated \(Int(Date().timeIntervalSince(context.state.updatedAt)))s ago")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            .padding()
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Circle().fill(color(for: context.state.phaseRaw)).frame(width: 12, height: 12)
                }
                DynamicIslandExpandedRegion(.center) {
                    Text(context.state.intersectionName)
                        .font(.caption)
                        .lineLimit(1)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("\(context.state.secondsRemaining)s")
                        .monospacedDigit()
                        .font(.headline)
                        .foregroundStyle(color(for: context.state.phaseRaw))
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text(shortPhase(context.state.phaseRaw))
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            } compactLeading: {
                Circle().fill(color(for: context.state.phaseRaw)).frame(width: 10, height: 10)
            } compactTrailing: {
                Text("\(context.state.secondsRemaining)")
                    .monospacedDigit()
            } minimal: {
                Circle().fill(color(for: context.state.phaseRaw)).frame(width: 10, height: 10)
            }
        }
    }

    private func shortPhase(_ raw: String) -> String {
        raw.capitalized
    }

    private func color(for phaseRaw: String) -> Color {
        switch phaseRaw {
        case "red": return .red
        case "green": return .green
        case "yellow": return .yellow
        default: return .secondary
        }
    }
}
