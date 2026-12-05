//
//  PurchaseServiceStub.swift
//  PremiumBricksTests
//
//  Created by Vova Trofymenko on 05.12.2026.
//

@testable import PremiumBricks

struct PurchaseServiceStub: PurchaseService {
    var purchaseError: PurchaseError?
    var restoreError: PurchaseError?

    func purchase(_ plan: Plan) async throws(PurchaseError) {
        if let purchaseError {
            throw purchaseError
        }
    }

    func restore() async throws(PurchaseError) {
        if let restoreError {
            throw restoreError
        }
    }
}
