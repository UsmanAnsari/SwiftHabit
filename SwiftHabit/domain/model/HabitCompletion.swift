//
//  HabitCompletion.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 22/07/2026.
//
import SwiftData
import Foundation

@Model
final class HabitCompletion {
    #Unique<HabitCompletion>([\.habit, \.completedDate])

    var id: UUID
    var completedDate: Date
    var habit: Habit?

    init(id: UUID = UUID(), completedDate: Date, habit: Habit? = nil) {
        self.id = id
        self.completedDate = completedDate
        self.habit = habit
    }
}
