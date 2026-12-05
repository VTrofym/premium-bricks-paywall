//
//  PurchaseError.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import Foundation

nonisolated enum PurchaseError: Error, Equatable, Sendable {
    case purchaseFailed
    case nothingToRestore
}
