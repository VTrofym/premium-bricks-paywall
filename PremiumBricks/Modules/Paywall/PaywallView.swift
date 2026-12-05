//
//  PaywallView.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import SwiftUI

struct PaywallView: View {
    @ObservedObject var viewModel: PaywallViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        GeometryReader { proxy in
            let scale = proxy.size.width / 390
            let headerOffset = max(0, proxy.safeAreaInsets.top - 54 * scale)
            ScrollView {
                VStack(spacing: 0) {
                    Spacer(minLength: 0)
                    PaywallSummaryView()
                        .padding(.top, 219 * scale + headerOffset)
                    Spacer(minLength: 0)
                    VStack(spacing: 16) {
                        PaywallPurchaseView(viewModel: viewModel)
                        PaywallFooterView(viewModel: viewModel)
                    }
                    .padding(.top, 24)
                }
                .frame(minHeight: proxy.size.height + proxy.safeAreaInsets.top)
                .background(alignment: .top) {
                    PaywallHeaderView()
                        .offset(y: headerOffset)
                }
            }
            .scrollIndicators(.hidden)
            .ignoresSafeArea(edges: .top)
            .overlay(alignment: .topTrailing) {
                closeButton
                    .padding(.top, 54 * scale + headerOffset)
                    .ignoresSafeArea(edges: .top)
            }
        }
        .background(.backgroundPrimary)
    }

    private var closeButton: some View {
        Button(action: close) {
            Image(.closeButton)
                .resizable()
                .frame(width: 32, height: 32)
        }
        .padding(.trailing, 16)
    }

    private func close() {
        dismiss()
    }
}

#Preview {
    PaywallView(viewModel: PaywallViewModel(purchaseService: MockPurchaseService()))
}
