//
//  HabitRowView.swift
//  Flow
//
//  Created by Rudi Muliawan on 23/12/26.
//

import SwiftUI

struct HabitRow: View {
    let habit: Habit
    
    var body: some View {
        HStack() {
            Text(habit.name)
            Spacer()
            Text("\(habit.currentStreak())")
        }
    }
}

#Preview {
    let habits = Habit.samples
    HabitRow(habit: habits.first!)
}
