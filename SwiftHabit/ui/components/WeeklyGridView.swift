//
//  WeeklyGridView.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 20/07/2026.
//

import SwiftUI

struct WeeklyGridView: View {
    let completions: [Bool]

    var body: some View {
        HStack(spacing: 4) {
            ForEach(completions.indices, id: \.self) { index in
                Circle()
                    .fill(completions[index] ? Color.green : Color.secondary.opacity(0.2))
                    .frame(width: 12, height: 12)
            }
        }
    }
}

#Preview {
    WeeklyGridView(completions: [true, true, false, true, true, true, false])
}
