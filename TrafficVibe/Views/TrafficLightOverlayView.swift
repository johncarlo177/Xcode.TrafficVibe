//
//  TrafficLightOverlayView.swift
//  TrafficVibe
//
//  Created by admin on 12/16/25.
//

import SwiftUI

struct TrafficLightOverlayView: View {
    let phase: TrafficLightPhase
    let seconds: Int
    let intersectionName: String
    let distanceMeters: Int
    let confidence: Double

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(phaseColor)
                .frame(width: 14, height: 14)
                .overlay(Circle().stroke(.white.opacity(0.35), lineWidth: 1))

            Text("\(seconds)")
                .font(.system(size: 44, weight: .bold, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(phaseColor)

            Spacer(minLength: 10)

            VStack(alignment: .trailing, spacing: 4) {
                Text(intersectionName)
                    .font(.headline)
                    .lineLimit(1)

                HStack(spacing: 6) {
                    Label("\(distanceMeters)m", systemImage: "location.fill")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Image(systemName: "figure.walk")
                        .foregroundStyle(.secondary)

                    Text("Conf \(Int(confidence * 100))%")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 14)
        .background(.ultraThinMaterial, in: Capsule(style: .continuous))
        .overlay(Capsule().stroke(.white.opacity(0.14), lineWidth: 1))
        .shadow(radius: 18)
    }

    private var phaseColor: Color {
        switch phase {
        case .green: return .green
        case .yellow: return .yellow
        case .red: return .red
        }
    }
}
