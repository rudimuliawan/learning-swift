//
//  HabitListView.swift
//  Flow
//
//  Created by Rudi Muliawan on 22/12/26.
//

import SwiftUI

struct HabitListView: View {

    @State private var store = HabitStore()
    @State private var isAdding = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach($store.habits) { $habit in
                        NavigationLink(value: habit) {
                            HabitRow(habit: $habit)
                        }
                    }
                    .onDelete { offsets in
                        store.delete(at: offsets)
                    }
                } header: {
                    Text(
                        "\(store.doneCount) of \(store.habits.count) done today"
                    )
                }
            }
            .navigationDestination(for: Habit.self) { habit in
                if let index = store.habits.firstIndex(
                    where: { $0.id == habit.id }
                ) {
                    HabitDetailView(habit: $store.habits[index])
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
                    store.add(name: name)
                }
            }
        }
    }
}

#Preview {
    HabitListView()
}
