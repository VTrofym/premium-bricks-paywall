//
//  PaywallAdvantageView.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import SwiftUI

struct PaywallAdvantageView: View {
    let advantage: PaywallAdvantage

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(advantage.icon)
                .resizable()
                .frame(width: 32, height: 32)
            VStack(alignment: .leading, spacing: 0) {
                Text(advantage.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.black)
                Text(advantage.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.textIconsSecondary)
            }
        }
    }
}

#Preview {
    PaywallAdvantageView(advantage: .curatedPieces)
}
