//
//  HabitListView.swift
//  Flow
//
//  Created by Rudi Muliawan on 22/12/26.
//

import SwiftUI

struct HabitListView: View {
    let habits = Habit.samples
  
    var body: some View {
        NavigationStack {
            List(habits) { habit in
                NavigationLink(value: habit) {
                    HabitRow(habit: habit)
                }
            }
            .navigationDestination(for: Habit.self) { habit in
                HabitDetailView(habit: habit)
            }
            .navigationTitle("Habits")
        }
    }
}

#Preview {
    HabitListView()
}
    
