//
//  HabitDetailView.swift
//  Flow
//
//  Created by Rudi Muliawan on 23/12/26.
//

import SwiftUI

struct HabitDetailView: View {

    @Binding var habit: Habit
    @State private var isEditing = false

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
                    Text("Undo")
                } else {
                    Text("Complete Today!")
                }
            }
        }
        .navigationTitle(habit.name)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    isEditing = true
                } label: {
                    Image(systemName: "pencil")
                }
            }
        }
        .sheet(isPresented: $isEditing) {
            HabitFormView(title: "Edit Habit", name: habit.name) { newName in
                habit.name = newName
            }
        }
    }
}

#Preview {
    @Previewable @State var habit = Habit.samples.first!
    NavigationStack {
        HabitDetailView(habit: $habit)
    }
}
