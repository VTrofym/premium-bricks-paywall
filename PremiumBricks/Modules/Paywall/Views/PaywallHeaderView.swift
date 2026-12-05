//
//  PaywallHeaderView.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import SwiftUI

struct PaywallHeaderView: View {
    var body: some View {
        GeometryReader { proxy in
            canvas
                .scaleEffect(proxy.size.width / 390, anchor: .topLeading)
        }
        .aspectRatio(390 / 270, contentMode: .fit)
    }

    private var canvas: some View {
        ZStack(alignment: .top) {
            Image(.paywallHeader)
                .resizable()
                .scaledToFill()
                .frame(height: 294)
                .offset(y: -31)
            fade
                .offset(y: 217)
        }
        .frame(width: 390, height: 270, alignment: .top)
    }

    private var fade: some View {
        LinearGradient(
            stops: [
                .init(color: .backgroundPrimary.opacity(0), location: 0),
                .init(color: .backgroundPrimary, location: 0.49),
            ],
            startPoint: .top,
            endPoint: .bottom,
        )
        .frame(height: 80)
    }
}

#Preview {
    PaywallHeaderView()
}
