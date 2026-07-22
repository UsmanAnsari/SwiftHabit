//
//  HabitIntent.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 22/07/2026.
//


enum HabitIntent {
    case addHabit(name: String)
    case toggleCompletion(Habit)
    case requestDelete(Habit)
    case confirmDelete
    case dismissDeleteDialog
    case selectFilter(Filter)
}
