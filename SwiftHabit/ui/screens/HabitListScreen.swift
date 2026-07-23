//
//  HabitListScreen.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 20/07/2026.
//


import SwiftUI
import SwiftData

struct HabitListScreen: View {
    @State private var store: HabitStore
    @State private var isPresentingAddHabit = false

    init(store: HabitStore) {
        _store = State(initialValue: store)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                OverallProgressBar(
                    completed: store.allHabits.filter(\.isCompletedToday).count,
                    total: store.allHabits.count
                )
                .padding(.horizontal)

                FilterChipRow(
                    selected: store.filter,
                    onSelect: { store.send(.selectFilter($0)) }
                )
                .padding(.horizontal)

                if store.habits.isEmpty {
                    ContentUnavailableView(
                        store.allHabits.isEmpty ? "No Habits Yet" : "Nothing Here",
                        systemImage: "checkmark.circle",
                        description: Text(store.allHabits.isEmpty
                            ? "Tap + to add your first habit."
                            : "No habits match this filter.")
                    )
                    .frame(maxHeight: .infinity)
                } else {
                    List(store.habits) { habitWithStreak in
                        HabitCardView(
                            habitWithStreak: habitWithStreak,
                            onToggle: { store.send(.toggleCompletion(habitWithStreak.habit)) },
                            onRequestDelete: { store.send(.requestDelete(habitWithStreak.habit)) }
                        )
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("SwiftHabit")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button { isPresentingAddHabit = true } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $isPresentingAddHabit) {
                AddHabitSheet { name in
                    store.send(.addHabit(name: name))
                }
            }
            .confirmationDialog(
                "Delete Habit?",
                isPresented: Binding(
                    get: { store.habitPendingDelete != nil },
                    set: { if !$0 { store.send(.dismissDeleteDialog) } }
                ),
                presenting: store.habitPendingDelete
            ) { habit in
                Button("Delete", role: .destructive) { store.send(.confirmDelete) }
                Button("Cancel", role: .cancel) { store.send(.dismissDeleteDialog) }
            } message: { habit in
                Text("This removes \"\(habit.name)\" and all its history. This can't be undone.")
            }
        }
    }
}

#Preview {
    let container = try! ModelContainer(
        for: Habit.self, HabitCompletion.self,
        configurations: .init(isStoredInMemoryOnly: true)
    )
    let store = HabitStore(modelContext: container.mainContext)
    store.send(.addHabit(name: "Read"))
    store.send(.addHabit(name: "Exercise"))
    store.send(.toggleCompletion(store.habits[0].habit))
    return HabitListScreen(store: store)
}
