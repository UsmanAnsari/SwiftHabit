//
//  Habit.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 22/07/2026.
//


import SwiftData
import Foundation

@Model
final class Habit {
    var id: UUID
    var name: String
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \HabitCompletion.habit)
    var completions: [HabitCompletion] = []

    init(id: UUID = UUID(), name: String, createdAt: Date = .now) {
        self.id = id
        self.name = name
        self.createdAt = createdAt
    }
}
