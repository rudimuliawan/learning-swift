//
//  HabitDetailView.swift
//  Flow
//
//  Created by Rudi Muliawan on 23/12/26.
//

import SwiftUI

struct HabitDetailView: View {

    @Binding var habit: Habit

    var body: some View {
        VStack {
            Text(
                "Streak: \(habit.currentStreak()) hari"
            ).padding().background(.orange)
            Text("Total check-in: \(habit.checkIns.count)")
            Button {
                habit.toggleToday()
            } label: {
                if habit.isDoneToday {
                    Text("Cancel")
                } else {
                    Text("Complete Today!")
                }
            }
        }
        .navigationTitle(habit.name)
    }
}

#Preview {
    @Previewable @State var habit = Habit.samples.first!
    HabitDetailView(habit: $habit)
}
