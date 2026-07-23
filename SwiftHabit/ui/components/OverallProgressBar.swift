//
//  OverallProgressBar.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 20/07/2026.
//
import SwiftUI

struct OverallProgressBar : View {
    let completed: Int
    let total: Int
    private var progress: Double {
            total == 0 ? 0 : Double(completed) / Double(total)
        }

        var body: some View {
            VStack(alignment: .leading, spacing: 6) {
                Text("\(completed) of \(total) done today")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                ProgressView(value: progress)
                    .tint(.accentColor)
            }
        }
    }

#Preview {
    OverallProgressBar(completed: 1, total: 4).padding()
}
