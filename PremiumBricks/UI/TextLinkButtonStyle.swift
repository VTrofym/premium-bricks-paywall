//
//  TextLinkButtonStyle.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import SwiftUI

struct TextLinkButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.footnote)
            .foregroundStyle(.accentPrimary)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .opacity(configuration.isPressed ? 0.5 : 1)
    }
}

extension ButtonStyle where Self == TextLinkButtonStyle {
    static var textLink: Self { Self() }
}
