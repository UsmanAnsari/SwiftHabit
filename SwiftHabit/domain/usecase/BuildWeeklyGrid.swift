//
//  BuildWeeklyGrid.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 22/07/2026.
//
import Foundation

func buildWeeklyGrid(
    completedDates: [Date],
    today: Date = .now,
    calendar: Calendar = .current
) -> [WeekDay] {
    let completedDays = Set(completedDates.map { calendar.startOfDay(for: $0) })
    let todayStart = calendar.startOfDay(for: today)

    return (0..<7).reversed().map { offset in
        let day = calendar.date(byAdding: .day, value: -offset, to: todayStart) ?? todayStart
        return WeekDay(date: day, isCompleted: completedDays.contains(day))
    }
}
