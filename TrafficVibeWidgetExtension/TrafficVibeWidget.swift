import WidgetKit
import SwiftUI

struct TrafficVibeEntry: TimelineEntry {
    let date: Date
    let snapshot: WidgetSnapshotModel?
}

struct TrafficVibeProvider: TimelineProvider {
    func placeholder(in context: Context) -> TrafficVibeEntry {
        .init(date: Date(), snapshot: .init(phase: "red", secondsRemaining: 28, intersectionName: "Main St & 5th", updatedAt: Date().timeIntervalSince1970))
    }

    func getSnapshot(in context: Context, completion: @escaping (TrafficVibeEntry) -> Void) {
        completion(.init(date: Date(), snapshot: WidgetStore.readSnapshot()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<TrafficVibeEntry>) -> Void) {
        let entry = TrafficVibeEntry(date: Date(), snapshot: WidgetStore.readSnapshot())

        // Conservative refresh (widgets aren't per-second). Adjust as you like.
        let next = Calendar.current.date(byAdding: .minute, value: 15, to: Date()) ?? Date().addingTimeInterval(900)
        completion(Timeline(entries: [entry], policy: .after(next)))
    }
}

struct TrafficVibeWidgetView: View {
    let entry: TrafficVibeEntry

    var body: some View {
        if let s = entry.snapshot {
            VStack(spacing: 8) {
                Text(s.phaseEnum.rawValue.capitalized)
                    .font(.headline)
                    .foregroundColor(phaseColor(s.phaseEnum))
                
                Text("\(s.secondsRemaining) seconds")
                    .font(.title)
                    .bold()
                    .foregroundColor(.primary)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(phaseColor(s.phaseEnum).opacity(0.1), in: RoundedRectangle(cornerRadius: 12))
        } else {
            VStack(spacing: 8) {
                Text("TrafficVibe")
                    .font(.headline)
                Text("No drive data yet.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    private func phaseColor(_ phase: TrafficLightPhase) -> Color {
        switch phase {
        case .green: return .green
        case .yellow: return .yellow
        case .red: return .red
        }
    }
}

@main
struct TrafficVibeWidget: Widget {
    let kind: String = "TrafficVibeWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: TrafficVibeProvider()) { entry in
            TrafficVibeWidgetView(entry: entry)
        }
        .configurationDisplayName("Traffic Light Status")
        .description("Displays current traffic light status and countdown.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

