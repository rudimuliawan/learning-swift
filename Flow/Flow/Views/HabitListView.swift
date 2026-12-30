//
//  HabitListView.swift
//  Flow
//
//  Created by Rudi Muliawan on 22/12/26.
//

import SwiftData
import SwiftUI

struct HabitListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Habit.name) private var habits: [Habit]

    @State private var isAdding = false

    var body: some View {
        NavigationStack {
            List {
                Section("Last 7 Days") {
                    WeeklyChartView(habits: habits)
                }

                Section {
                    ForEach(habits) { habit in
                        NavigationLink(value: habit) {
                            HabitRow(habit: habit)
                        }
                    }
                    .onDelete { offsets in
                        for index in offsets {
                            modelContext.delete(habits[index])
                        }
                    }
                } header: {
                    Text(
                        "\(doneCount) of \(habits.count) done today"
                    )
                }
            }
            .navigationDestination(for: Habit.self) { habit in
                if let index = habits.firstIndex(
                    where: { $0.id == habit.id }
                ) {
                    HabitDetailView(habit: habits[index])
                }
            }
            .navigationTitle("Habits")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        isAdding = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $isAdding) {
                HabitFormView(title: "Add New Habit", name: "") { name in
                    modelContext.insert(
                        Habit(name: name, checkIns: [])
                    )
                }
            }
        }
    }

    var doneCount: Int {
        return habits.filter({ $0.isDoneToday }).count
    }
}

#Preview {
    HabitListView().modelContainer(
        for: Habit.self,
        inMemory: true
    )
}
