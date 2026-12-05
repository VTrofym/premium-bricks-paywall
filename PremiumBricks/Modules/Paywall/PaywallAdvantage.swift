//
//  PaywallAdvantage.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import SwiftUI

enum PaywallAdvantage: CaseIterable, Identifiable {
    case curatedPieces
    case freeShipping
    case buildGuides
    case cancelAnytime

    var id: Self { self }

    var icon: ImageResource {
        switch self {
        case .curatedPieces: .featurePieces
        case .freeShipping: .featureShipping
        case .buildGuides: .featureGuides
        case .cancelAnytime: .featureCancel
        }
    }

    var title: LocalizedStringKey {
        switch self {
        case .curatedPieces: "500+ curated pieces"
        case .freeShipping: "Free shipping, monthly"
        case .buildGuides: "Exclusive build guides"
        case .cancelAnytime: "Cancel anytime"
        }
    }

    var subtitle: LocalizedStringKey {
        switch self {
        case .curatedPieces: "Hand-picked for each build set"
        case .freeShipping: "New crate at your door every month"
        case .buildGuides: "Step-by-step in the companion app"
        case .cancelAnytime: "No questions, no fees"
        }
    }
}
