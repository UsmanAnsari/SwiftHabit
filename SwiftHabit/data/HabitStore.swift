//
//  HabitStore.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 22/07/2026.
//

import SwiftData
import Foundation

@MainActor
@Observable
final class HabitStore {
    private(set) var allHabits: [HabitWithStreak] = []
    var filter: Filter = .all
    var habitPendingDelete: Habit?

    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        reload()
    }

    var habits: [HabitWithStreak] {
        switch filter {
        case .all: allHabits
        case .pending: allHabits.filter { !$0.isCompletedToday }
        case .completed: allHabits.filter { $0.isCompletedToday }
        }
    }

    func send(_ intent: HabitIntent) {
        switch intent {
        case .addHabit(let name):
            addHabit(name: name)
        case .toggleCompletion(let habit):
            toggleCompletion(habit)
        case .requestDelete(let habit):
            habitPendingDelete = habit
        case .confirmDelete:
            confirmDelete()
        case .dismissDeleteDialog:
            habitPendingDelete = nil
        case .selectFilter(let filter):
            self.filter = filter
        }
    }

    func reload() {
        let descriptor = FetchDescriptor<Habit>(sortBy: [SortDescriptor(\.createdAt)])
        let fetched = (try? modelContext.fetch(descriptor)) ?? []
        let calendar = Calendar.current

        allHabits = fetched.map { habit in
            let dates = habit.completions.map(\.completedDate)
            let streak = calculateStreak(from: dates)
            return HabitWithStreak(
                habit: habit,
                currentStreak: streak.current,
                bestStreak: streak.best,
                weeklyGrid: buildWeeklyGrid(completedDates: dates),
                isCompletedToday: dates.contains { calendar.isDate($0, inSameDayAs: .now) }
            )
        }
    }

    private func addHabit(name: String) {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedName.isEmpty else { return }
        modelContext.insert(Habit(name: trimmedName))
        save()
        reload()
    }

    private func toggleCompletion(_ habit: Habit) {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: .now)

        if let existing = habit.completions.first(where: { calendar.isDate($0.completedDate, inSameDayAs: today) }) {
            modelContext.delete(existing)
        } else {
            modelContext.insert(HabitCompletion(completedDate: today, habit: habit))
        }
        save()
        reload()
    }
    
    private func confirmDelete() {
        guard let habit = habitPendingDelete else { return }
        modelContext.delete(habit)
        habitPendingDelete = nil
        save()
        reload()
    }

    private func save() {
        do {
            try modelContext.save()
        } catch {
            print("SwiftHabit: failed to save — \(error)")
        }
    }
}
