//
//  PaywallViewModel.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import Combine
import SwiftUI

final class PaywallViewModel: ObservableObject {
    @Published private(set) var selectedPlan: Plan = .monthly
    @Published private(set) var state: State = .idle

    private let purchaseService: any PurchaseService

    var ctaTitle: LocalizedStringKey {
        selectedPlan.freeTrialDays == nil ? "Continue" : "Start Free Trial"
    }

    var isBusy: Bool {
        state == .purchasing || state == .restoring
    }

    init(purchaseService: any PurchaseService) {
        self.purchaseService = purchaseService
    }

    func select(_ plan: Plan) {
        guard !isBusy else {
            return
        }
        selectedPlan = plan
    }

    func purchase() async {
        guard !isBusy else {
            return
        }
        state = .purchasing
        do {
            try await purchaseService.purchase(selectedPlan)
            state = .succeeded(.purchased)
        } catch {
            state = .failed(error)
        }
    }

    func restore() async {
        guard !isBusy else {
            return
        }
        state = .restoring
        do {
            try await purchaseService.restore()
            state = .succeeded(.restored)
        } catch {
            state = .failed(error)
        }
    }

    func dismissResult() {
        state = .idle
    }
}

extension PaywallViewModel {
    enum State: Equatable {
        case idle
        case purchasing
        case restoring
        case succeeded(Success)
        case failed(PurchaseError)
    }

    enum Success: Equatable {
        case purchased
        case restored
    }
}
