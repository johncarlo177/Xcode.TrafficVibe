
//
//  OnboardingView.swift
//  TrafficVibe
//
//  Created by admin on 12/16/25.
//

import SwiftUI

struct OnboardingView: View {
    @State private var questionIndex = 0
    @State private var answer = ""
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding: Bool = false

    // Onboarding Questions
    let questions = [
        "What's your name?",
        "What's your preferred traffic light behavior?",
        "Would you like notifications for traffic light updates?"
    ]
    
    let options = [
        "Name",
        "Behavior",
        "Notifications"
    ]
    
    var body: some View {
        VStack {
            if questionIndex < questions.count {
                Text(questions[questionIndex])
                    .font(.title)
                    .padding()
                
                TextField("Answer here", text: $answer)
                    .padding()
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                Button("Next") {
                    if questionIndex < questions.count - 1 {
                        questionIndex += 1
                    } else {
                        completeOnboarding()
                    }
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
            } else {
                Text("Thank you for completing onboarding!")
                    .font(.title)
                    .padding()
            }
        }
        .padding()
    }

    // Mark onboarding as completed
    private func completeOnboarding() {
        hasCompletedOnboarding = true
    }
}
