//
//  AddHabitSheet.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 22/07/2026.
//


import SwiftUI

struct AddHabitSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""

    let onAdd: (String) -> Void



    var body: some View {
        NavigationStack {
            Form {
                Section("Name") {
                    TextField("Habit name", text: $name)
                }
            }
            .navigationTitle("New Habit")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        onAdd(name)
                        dismiss()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}
