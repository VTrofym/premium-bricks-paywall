//
//  PaywallFooterView.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import SwiftUI

struct PaywallFooterView: View {
    @ObservedObject var viewModel: PaywallViewModel
    @Environment(\.openURL) private var openURL

    var body: some View {
        HStack(spacing: 8) {
            Button("Restore Purchases", action: restore)
            Button("Terms of Use") {
                open("https://www.apple.com/legal/internet-services/itunes/dev/stdeula/")
            }
            Button("Privacy Policy") {
                open("https://example.com/privacy")
            }
        }
        .buttonStyle(.textLink)
    }

    private func restore() {
        Task {
            await viewModel.restore()
        }
    }

    private func open(_ link: String) {
        guard let url = URL(string: link) else {
            return
        }
        openURL(url)
    }
}

#Preview {
    PaywallFooterView(viewModel: PaywallViewModel(purchaseService: MockPurchaseService()))
}
