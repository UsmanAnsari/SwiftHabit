//
//  HabitCardView.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 20/07/2026.
//


import SwiftUI

struct HabitCardView: View {
    let habitWithStreak: HabitWithStreak
    let onToggle: () -> Void
    let onRequestDelete: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Text(habitWithStreak.habit.name.first!.uppercased())
                .font(.system(size: 32))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(habitWithStreak.habit.name)
                    .font(.headline)

                HStack(spacing: 4) {
                    Image(systemName: "flame.fill")
                        .foregroundStyle(habitWithStreak.currentStreak > 0 ? .orange : .secondary)
                    Text("\(habitWithStreak.currentStreak) day streak")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                WeeklyGridView(completions: habitWithStreak.weeklyGrid.map(\.isCompleted))
            }

            Spacer()

            Button {
                withAnimation(.snappy) {
                    onToggle()
                }
            } label: {
                Image(systemName: habitWithStreak.isCompletedToday ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 28))
                    .foregroundStyle(habitWithStreak.isCompletedToday ? .green : .secondary)
            }
            .buttonStyle(.plain)
        }
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
        .swipeActions(edge: .trailing) {
            Button("Delete", role: .destructive, action: onRequestDelete)
        }
    }
}
