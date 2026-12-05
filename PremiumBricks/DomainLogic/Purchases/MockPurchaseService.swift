//
//  MockPurchaseService.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import Foundation

actor MockPurchaseService: PurchaseService {
    private let delay: Duration
    private var purchaseAttempts = 0
    private var hasActiveSubscription = false

    init(delay: Duration = .seconds(1.5)) {
        self.delay = delay
    }

    func purchase(_ plan: Plan) async throws(PurchaseError) {
        await simulateNetworkDelay()
        purchaseAttempts += 1
        guard !purchaseAttempts.isMultiple(of: 2) else {
            throw .purchaseFailed
        }
        hasActiveSubscription = true
    }

    func restore() async throws(PurchaseError) {
        await simulateNetworkDelay()
        guard hasActiveSubscription else {
            throw .nothingToRestore
        }
    }

    private func simulateNetworkDelay() async {
        try? await Task.sleep(for: delay)
    }
}
