//
//  PreviewHabit.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 20/07/2026.
//


import Foundation

struct PreviewHabit: Identifiable {
    let id = UUID()
    let name: String
    let emoji: String
    let currentStreak: Int
    let bestStreak: Int
    let weeklyCompletions: [Bool]
    let isCompletedToday: Bool
}

extension PreviewHabit {
    static let samples: [PreviewHabit] = [
        PreviewHabit(name: "Read", emoji: "📖", currentStreak: 5, bestStreak: 12,
                     weeklyCompletions: [true, true, false, true, true, true, false],
                     isCompletedToday: false),
        PreviewHabit(name: "Meditate", emoji: "🧘", currentStreak: 12, bestStreak: 12,
                     weeklyCompletions: [true, true, true, true, true, true, true],
                     isCompletedToday: true),
        PreviewHabit(name: "Exercise", emoji: "💪", currentStreak: 0, bestStreak: 8,
                     weeklyCompletions: [false, false, true, false, false, false, false],
                     isCompletedToday: false),
        PreviewHabit(name: "Drink Water", emoji: "💧", currentStreak: 3, bestStreak: 20,
                     weeklyCompletions: [true, false, true, true, true, false, false],
                     isCompletedToday: false)
    ]
}
