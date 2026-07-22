//
//  HabitListScreen.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 20/07/2026.
//


import SwiftUI

struct HabitListScreen: View {
    let habits: [PreviewHabit] = PreviewHabit.samples
    @State private var selectedFilter: Filter = .all

    private var completedToday: Int {
        habits.filter(\.isCompletedToday).count
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                OverallProgressBar(completed: completedToday, total: habits.count)
                    .padding(.horizontal)

                FilterChipRow(selected: $selectedFilter)
                    .padding(.horizontal)

                List(habits) { habit in
                    HabitCardView(habit: habit)
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                }
                .listStyle(.plain)
            }
            .navigationTitle("SwiftHabit")
        }
    }
}

#Preview {
    HabitListScreen()
}