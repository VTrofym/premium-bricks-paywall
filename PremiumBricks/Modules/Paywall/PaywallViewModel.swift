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

    var isShowingResult: Bool {
        switch state {
        case .succeeded, .failed: true
        case .idle, .purchasing, .restoring: false
        }
    }

    var resultTitle: LocalizedStringKey {
        switch state {
        case .succeeded(.purchased): "You're all set"
        case .succeeded(.restored): "Purchases restored"
        case .failed(.purchaseFailed): "Purchase failed"
        case .failed(.nothingToRestore): "Nothing to restore"
        case .idle, .purchasing, .restoring: ""
        }
    }

    var resultMessage: LocalizedStringKey {
        switch state {
        case .succeeded(.purchased): "Your Premium Bricks subscription is active."
        case .succeeded(.restored): "Your Premium Bricks subscription is active again."
        case .failed(.purchaseFailed): "Something went wrong. Please try again."
        case .failed(.nothingToRestore): "We couldn't find any previous purchases."
        case .idle, .purchasing, .restoring: ""
        }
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
        guard isShowingResult else {
            return
        }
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
