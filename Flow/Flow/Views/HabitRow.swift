//
//  HabitRowView.swift
//  Flow
//
//  Created by Rudi Muliawan on 23/12/26.
//

import SwiftUI

struct HabitRow: View {
    @Binding var habit: Habit
    
    var body: some View {
        HStack() {
            Button {
                habit.toggleToday()
            } label: {
                if habit.isDoneToday {
                    Image(systemName: "checkmark.circle.fill")
                } else {
                    Image(systemName: "circle")
                }
            } .buttonStyle(.borderless)
            
            Text(habit.name)
            Spacer()
            Text("\(habit.currentStreak())")
        }
    }
}

#Preview {
    @Previewable @State var habits = Habit.samples
    HabitRow(habit: $habits.first!)
}
