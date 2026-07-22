//
//  HabitWithStreak.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 22/07/2026.
//


import Foundation

struct HabitWithStreak: Identifiable {
    let habit: Habit
    let currentStreak: Int
    let bestStreak: Int
    let weeklyGrid: [WeekDay]
    let isCompletedToday: Bool
    var id: UUID { habit.id }
}
