//
//  HabitDetailView.swift
//  Flow
//
//  Created by Rudi Muliawan on 23/12/26.
//

import SwiftUI

struct HabitDetailView: View {
    let habit: Habit
    
    var body: some View {
        VStack() {
            Text("Streak: \(habit.currentStreak()) hari").padding().background(.orange)
            Text("Total check-in: \(habit.checkIns.count)")
        }
        .navigationTitle(habit.name)
    }
}

#Preview {
    HabitDetailView(habit: Habit.samples.first!)
}
