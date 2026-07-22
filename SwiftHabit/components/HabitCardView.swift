//
//  HabitCardView.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 20/07/2026.
//


import SwiftUI

struct HabitCardView: View {
    let habit: PreviewHabit

    var body: some View {
        HStack(spacing: 12) {
            Text(habit.emoji)
                .font(.system(size: 32))

            VStack(alignment: .leading, spacing: 4) {
                Text(habit.name)
                    .font(.headline)

                HStack(spacing: 4) {
                    Image(systemName: "flame.fill")
                        .foregroundStyle(habit.currentStreak > 0 ? .orange : .secondary)
                    Text("\(habit.currentStreak) day streak")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                WeeklyGridView(completions: habit.weeklyCompletions)
            }

            Spacer()

            Button {

            } label: {
                Image(systemName: habit.isCompletedToday ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 28))
                    .foregroundStyle(habit.isCompletedToday ? .green : .secondary)
            }
            .buttonStyle(.plain)
        }
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    HabitCardView(habit: PreviewHabit.samples[0])
        .padding()
}
