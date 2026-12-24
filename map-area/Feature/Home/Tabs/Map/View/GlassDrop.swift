//
//  GlassDrop.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

/// put it inside a GlassEffectContainer, or the shapes don't melt together
struct GlassDrop: ViewModifier {
    var isShown = true
    var radius = Radius.buttonMax

    func body(content: Content) -> some View {
        let size = isShown ? nil : Size.tapx44
        let shape = RoundedRectangle(
            cornerRadius: isShown ? radius : Size.tapx44 / 2
        )

        content
            .opacity(isShown ? 1 : 0)
            .frame(width: size, height: size, alignment: .topLeading)
            .clipShape(shape)
            .glassEffect(.regular.interactive(), in: shape)
    }
}
