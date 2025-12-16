//
//  MainTabView.swift
//  TrafficVibe
//
//  Created by admin on 12/16/25.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            NavigationView {
                DriveView()
            }
            .tabItem {
                Label("Drive", systemImage: "car.fill")
            }
        }
    }
}
