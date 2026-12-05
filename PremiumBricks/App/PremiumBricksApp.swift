//
//  PremiumBricksApp.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import SwiftUI

@main
struct PremiumBricksApp: App {
    @StateObject private var paywallViewModel = PaywallViewModel(purchaseService: MockPurchaseService())

    var body: some Scene {
        WindowGroup {
            PaywallView(viewModel: paywallViewModel)
        }
    }
}
