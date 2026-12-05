//
//  PaywallSummaryView.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import SwiftUI

struct PaywallSummaryView: View {
    var body: some View {
        VStack(spacing: 20) {
            heading
            advantages
        }
        .padding(.horizontal, 28)
    }

    private var heading: some View {
        VStack(spacing: 4) {
            Text("Premium Bricks")
                .font(.title2.bold())
                .foregroundStyle(.textIconsHeading)
            Text("A curated crate of LEGO pieces, delivered\nto your door every month.")
                .font(.subheadline)
                .foregroundStyle(.textIconsSecondary)
        }
        .multilineTextAlignment(.center)
    }

    private var advantages: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach(PaywallAdvantage.allCases) { advantage in
                PaywallAdvantageView(advantage: advantage)
            }
        }
    }
}

#Preview {
    PaywallSummaryView()
}
