//
//  CalculateStreak.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 22/07/2026.
//


import Foundation

func calculateStreak(
    from dates: [Date],
    today: Date = .now,
    calendar: Calendar = .current
) -> (current: Int, best: Int) {
    let days = Array(Set(dates.map { calendar.startOfDay(for: $0) })).sorted()
    guard let mostRecent = days.last else { return (0, 0) }

    var bestStreak = 1
    var runLength = 1

    for index in 1..<days.count {
        let gap = calendar.dateComponents([.day], from: days[index - 1], to: days[index]).day ?? 0
        runLength = gap == 1 ? runLength + 1 : 1
        bestStreak = max(bestStreak, runLength)
    }

    let todayStart = calendar.startOfDay(for: today)
    let gapFromToday = calendar.dateComponents([.day], from: mostRecent, to: todayStart).day ?? 0
    let current = gapFromToday <= 1 ? runLength : 0

    return (current, bestStreak)
}