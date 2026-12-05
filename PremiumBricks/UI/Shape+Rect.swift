//
//  Shape+Rect.swift
//  PremiumBricks
//
//  Created by Vova Trofymenko on 05.12.2026.
//

import SwiftUI

extension Shape where Self == RoundedRectangle {
    static func rect(cornerRadius: CGFloat) -> Self {
        RoundedRectangle(cornerRadius: cornerRadius)
    }
}
