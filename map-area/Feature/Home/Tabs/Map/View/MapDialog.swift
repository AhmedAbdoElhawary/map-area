//
//  MapDialog.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

struct MapDialog: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let image: ImageResource
    let title: LocalizedStringResource
    let text: LocalizedStringResource
    var isShown = true

    var body: some View {
        ZStack {
            if isShown {
                HStack(spacing: Gap.s12) {
                    Image(image)
                        .resizable()
                        .scaledToFit()
                        .frame(width: Size.magnifierx88)
                        .accessibilityHidden(true)

                    VStack(alignment: .leading, spacing: Gap.s4) {
                        Text(title)
                            .titleSerif()

                        Text(text)
                            .subhead(color: .vInk)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(Gap.s16)
                .modifier(MapGlass(radius: Radius.floatingCardx26))
                .accessibilityElement(children: .combine)
                .transition(
                    reduceMotion ? .opacity : .offset(y: Gap.s40).combined(with: .opacity)
                )
            }
        }
        .animation(
            Motion.resolved(Motion.standard, reduce: reduceMotion),
            value: isShown
        )
        /// taps go to the map under it
        .allowsHitTesting(false)
    }
}
