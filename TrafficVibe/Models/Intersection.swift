//
//  Intersection.swift
//  TrafficVibe
//
//  Created by admin on 12/16/25.
//

import Foundation

struct Intersection: Identifiable, Codable {
    let id: UUID
    let name: String
    let lat: Double
    let lon: Double
    let distanceMeters: Int
}
