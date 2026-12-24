//
//  Hab.swift
//  Flow
//
//  Created by Rudi Muliawan on 24/12/26.
//

import SwiftUI

struct HabitFormView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var name: String
    private var trimmedName: String {
        return name.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    @FocusState private var isNameFocused: Bool
    let title: String
    let onSave: (String) -> Void

    init(
        title: String = "New Habit",
        name: String = "",
        onSave: @escaping (String) -> Void
    ) {
        self.title = title
        self.onSave = onSave
        _name = State(initialValue: name)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                TextField(
                    "New Habit",
                    text: $name,
                )
                .focused($isNameFocused)
            }
            .onAppear {
                isNameFocused = true
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        dismiss()
                    } label: {
                        Text("Cancel")
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        onSave(trimmedName)
                        dismiss()
                    } label: {
                        Text("Save")
                    }
                    .disabled(trimmedName.isEmpty)
                }
            }
        }
    }
}

#Preview {
    var habit = Habit.samples.first!
    HabitFormView(title: habit.name, name: habit.name) { newName in
        habit.name = newName
    }
}
