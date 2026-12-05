//
//  PaywallPurchaseView.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import SwiftUI

struct PaywallPurchaseView: View {
    @ObservedObject var viewModel: PaywallViewModel

    var body: some View {
        VStack(spacing: 12) {
            plans
            VStack(spacing: 6) {
                Button(action: purchase) {
                    ZStack {
                        Text(viewModel.ctaTitle)
                            .opacity(viewModel.state == .purchasing ? 0 : 1)
                        if viewModel.state == .purchasing {
                            ProgressView()
                                .tint(.white)
                        }
                    }
                }
                .buttonStyle(.primary)
                conditions
            }
        }
        .padding(.horizontal, 16)
    }

    private var plans: some View {
        VStack(spacing: 8) {
            ForEach(Plan.allCases) { plan in
                PlanOptionView(
                    plan: plan,
                    isSelected: plan == viewModel.selectedPlan,
                ) {
                    viewModel.select(plan)
                }
            }
        }
    }

    private var conditions: some View {
        VStack(spacing: 0) {
            Text("Auto-renews at the price above until canceled in Settings")
            Text("Cancel at least 24h before renewal.")
        }
        .font(.caption)
        .foregroundStyle(.textIconsSecondary)
        .multilineTextAlignment(.center)
    }

    private func purchase() {
        Task {
            await viewModel.purchase()
        }
    }
}

#Preview {
    PaywallPurchaseView(viewModel: PaywallViewModel(purchaseService: MockPurchaseService()))
        .background(.backgroundPrimary)
}
