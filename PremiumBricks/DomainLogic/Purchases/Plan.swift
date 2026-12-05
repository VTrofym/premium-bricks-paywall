//
//  Plan.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import Foundation

nonisolated enum Plan: CaseIterable, Identifiable, Sendable {
    case yearly
    case monthly

    var id: Self { self }

    var displayPrice: String {
        switch self {
        case .yearly: "$129.99"
        case .monthly: "$14.99"
        }
    }

    var freeTrialDays: Int? {
        switch self {
        case .yearly: nil
        case .monthly: 7
        }
    }

    var isBestValue: Bool {
        self == .yearly
    }
}
