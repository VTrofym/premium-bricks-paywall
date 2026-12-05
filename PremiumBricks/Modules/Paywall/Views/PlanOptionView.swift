//
//  PlanOptionView.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import SwiftUI

struct PlanOptionView: View {
    let plan: Plan
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                selector
                VStack(alignment: .leading, spacing: 2) {
                    titleRow
                    details
                }
                Spacer(minLength: 8)
                Text(verbatim: plan.displayPrice)
                    .font(.headline)
                    .foregroundStyle(.textIconsPrimary)
            }
            .padding(12)
            .background(.surfacePrimary, in: .rect(cornerRadius: 12))
            .overlay {
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(.accentPrimary, lineWidth: 2)
                    .opacity(isSelected ? 1 : 0)
            }
            .contentShape(.rect(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }

    private var selector: some View {
        Image(isSelected ? .selectorChecked : .selectorEmpty)
            .resizable()
            .frame(width: 24, height: 24)
    }

    private var titleRow: some View {
        HStack(spacing: 8) {
            Text(plan.title)
                .font(.headline)
                .foregroundStyle(.textIconsPrimary)
            if plan.isBestValue {
                bestValueBadge
            }
        }
    }

    private var bestValueBadge: some View {
        Text("Best Value")
            .font(.system(size: 10, weight: .semibold))
            .textCase(.uppercase)
            .foregroundStyle(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 2)
            .background(.accentSuccess, in: .rect(cornerRadius: 6))
    }

    private var details: some View {
        HStack(spacing: 8) {
            switch plan {
            case .yearly:
                Text("$10.83 / month")
                Image(.paywallPriceSeparator)
                    .resizable()
                    .frame(width: 1, height: 20)
                Text("Save 30%")
            case .monthly:
                Text("7-day free trial, then billed monthly")
            }
        }
        .font(.footnote)
        .foregroundStyle(.textIconsSecondary)
    }
}

#Preview {
    VStack(spacing: 8) {
        PlanOptionView(plan: .yearly, isSelected: false) {}
        PlanOptionView(plan: .monthly, isSelected: true) {}
    }
    .padding()
    .background(.backgroundPrimary)
}
