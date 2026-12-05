//
//  PurchaseService.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import Foundation

nonisolated protocol PurchaseService: Sendable {
    func purchase(_ plan: Plan) async throws(PurchaseError)
    func restore() async throws(PurchaseError)
}
