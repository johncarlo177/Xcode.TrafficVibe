//
//  DriveView_Previews.swift
//  TrafficVibe
//
//  Created by admin on 12/16/25.
//

import SwiftUI

struct DriveView_Previews: PreviewProvider {
    static var previews: some View {
        DriveView() // Using the default mock data
            .previewDevice("iPhone 14 Pro")
            .previewLayout(.sizeThatFits)
    }
}
