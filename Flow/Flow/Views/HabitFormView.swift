//
//  Hab.swift
//  Flow
//
//  Created by Rudi Muliawan on 24/12/26.
//

import SwiftUI

struct HabitFormView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    
    private var trimmedName: String {
        return name.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    let onSave: (String) -> Void

    var body: some View {
        NavigationStack {
            Form {
                TextField(
                    "New Habit",
                    text: $name,
                )
            }
            .navigationTitle("New Habit")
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
    HabitFormView { (name) in
        print(name)
    }
}
