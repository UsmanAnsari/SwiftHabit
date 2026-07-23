//
//  FilterChipRow.swift
//  SwiftHabit
//
//  Created by Usman Ansari on 20/07/2026.
//
import SwiftUI

struct FilterChipRow: View {
    let selected: Filter
    let onSelect: (Filter) -> Void

    var body: some View {
        HStack(spacing: 8) {
            ForEach(Filter.allCases, id: \.self) { option in
                Text(option.rawValue)
                    .font(.subheadline)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 6)
                    .background(
                        Capsule().fill(selected == option ? Color.accentColor : Color.secondary.opacity(0.15))
                    )
                    .foregroundStyle(selected == option ? .white : .primary)
                    .onTapGesture { onSelect(option) }
            }
        }
    }
}

#Preview {
    FilterChipRow(selected: .all, onSelect: { _ in })
}
