//
//  HabitListView.swift
//  Flow
//
//  Created by Rudi Muliawan on 22/12/26.
//

import SwiftUI

struct HabitListView: View {
    @State private var store = HabitStore()
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach($store.habits) { $habit in
                        NavigationLink(value: habit) {
                            HabitRow(habit: $habit)
                        }
                    }
                } header: {
                    Text("\(store.doneCount) of \(store.habits.count) done today")
                }
            }
            .navigationDestination(for: Habit.self) { habit in
                if let index = store.habits.firstIndex(
                    where: {$0.id == habit.id}
                ) {
                    HabitDetailView(habit: $store.habits[index])
                }
            }
            .navigationTitle("Habits")
        }
    }
}

#Preview {
    HabitListView()
}
    
