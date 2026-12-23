//
//  HabitListView.swift
//  Flow
//
//  Created by Rudi Muliawan on 22/12/26.
//

import SwiftUI

struct HabitListView: View {
    @State private var habits = Habit.samples

    private var doneCount: Int {
        return habits.filter({$0.isDoneToday}).count
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach($habits) { $habit in
                        NavigationLink(value: habit) {
                            HabitRow(habit: $habit)
                        }
                    }
                } header: {
                    Text("\(doneCount) of \($habits.count) done today")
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
    
