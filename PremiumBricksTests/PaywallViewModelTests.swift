//
//  PaywallViewModelTests.swift
//  PremiumBricksTests
//
//  Created by Vova Trofymenko on 05.12.2026.
//

@testable import PremiumBricks
import SwiftUI
import Testing

@MainActor
@Suite("PaywallViewModel")
struct PaywallViewModelTests {
    @Test(
        "CTA title depends on the selected plan",
        arguments: [
            (Plan.monthly, "Start Free Trial"),
            (.yearly, "Continue"),
        ],
    )
    func ctaTitle(plan: Plan, expected: String) {
        let viewModel = PaywallViewModel(purchaseService: PurchaseServiceStub())

        viewModel.select(plan)

        #expect(viewModel.ctaTitle == LocalizedStringKey(expected))
    }

    @Test("purchase succeeds")
    func purchaseSucceeds() async {
        let viewModel = PaywallViewModel(purchaseService: PurchaseServiceStub())

        await viewModel.purchase()

        #expect(viewModel.state == .succeeded(.purchased))
    }

    @Test("purchase fails when the service throws")
    func purchaseFails() async {
        let viewModel = PaywallViewModel(
            purchaseService: PurchaseServiceStub(purchaseError: .purchaseFailed),
        )

        await viewModel.purchase()

        #expect(viewModel.state == .failed(.purchaseFailed))
    }

    @Test("restore fails when there is nothing to restore")
    func restoreWithoutPurchaseFails() async {
        let viewModel = PaywallViewModel(
            purchaseService: PurchaseServiceStub(restoreError: .nothingToRestore),
        )

        await viewModel.restore()

        #expect(viewModel.state == .failed(.nothingToRestore))
    }
}
