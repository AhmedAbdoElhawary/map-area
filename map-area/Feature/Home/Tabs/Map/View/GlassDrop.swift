//
//  GlassDrop.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

/// put it inside a GlassGroup, or the shapes don't melt together
struct GlassDrop: ViewModifier {
    var isShown = true
    var radius = Radius.buttonMax

    func body(content: Content) -> some View {
        let size = isShown ? nil : Size.tapx44
        let shape = RoundedRectangle(
            cornerRadius: isShown ? radius : Size.tapx44 / 2
        )

        let drop = content
            .opacity(isShown ? 1 : 0)
            .frame(width: size, height: size, alignment: .topLeading)
            .clipShape(shape)

        if #available(iOS 26, *) {
            drop.glassEffect(.regular.interactive(), in: shape)
        } else {
            /// blurs don't melt together, so the hidden one would cover the shown one
            drop.modifier(MapGlass(radius: radius)).opacity(isShown ? 1 : 0)
        }
    }
}

struct GlassGroup<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        if #available(iOS 26, *) {
            GlassEffectContainer(spacing: 10) { content }
        } else {
            content
        }
    }
}
