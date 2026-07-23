//
//  WeekDay.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 22/07/2026.
//

import Foundation

struct WeekDay: Identifiable {
    var id: Date { date }
    let date: Date
    let isCompleted: Bool
}
