//
//  SwiftHabitApp.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 20/07/2026.
//

import SwiftUI
import SwiftData

@main
struct SwiftHabitApp: App {
    let container: ModelContainer
        let store: HabitStore

        init() {
            do {
                container = try ModelContainer(for: Habit.self, HabitCompletion.self)
            } catch {
                fatalError("Failed to create ModelContainer: \(error)")
            }
            store = HabitStore(modelContext: container.mainContext)
        }

        var body: some Scene {
            WindowGroup {
                HabitListScreen(store: store)
            }
            .modelContainer(container)
        }
    }
