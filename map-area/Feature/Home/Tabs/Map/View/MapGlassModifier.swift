//
//  MapGlassModifier.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import MapKit
import SwiftUI

struct MapGlass: ViewModifier {
    @Environment(\.accessibilityReduceTransparency) private var isSolid
    let radius: CGFloat

    func body(content: Content) -> some View {
        content
            .background(
                isSolid ? .vSurface : .vGlassThin,
                in: .rect(cornerRadius: radius)
            )
            .background(.ultraThinMaterial, in: .rect(cornerRadius: radius))
            .overlay {
                RoundedRectangle(cornerRadius: radius)
                    .strokeBorder(.vGlassStroke, lineWidth: Stroke.s1)
            }
            .shadow(.float)
    }
}
