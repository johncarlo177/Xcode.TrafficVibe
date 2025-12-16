//
//  TrafficLightSignal.swift
//  TrafficVibe
//
//  Created by admin on 12/16/25.
//

import Foundation

struct TrafficLightSignal: Identifiable, Codable {
    let id: UUID
    let intersectionName: String
    var phase: TrafficLightPhase
    var secondsRemaining: Int
}

