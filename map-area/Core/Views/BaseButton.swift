//
//  BaseButton.swift
//  map-area
//
//  Created by ahmed elhawary on 21/12/2026.
//

import SwiftUI

struct BaseButton: View {
    var icon: UImage? = nil
    let title: LocalizedStringResource
    var infiniteWidth: Bool = false
    var isSecondary = false
    let action: () -> Void
    
    var body: some View {
        let color: Color = isSecondary ? .vInk : .vOnPrimary

        Button(action: action) {
            HStack {
                icon
                    .foregroundStyle(color)

                Text(title)
                    .calloutStrong(color: color)
            }
            .padding(.horizontal, Gap.s24)
            .padding(.vertical, Gap.s16)
            .frame(maxWidth:infiniteWidth ? .infinity : nil)
            .background(isSecondary ? .vFillMuted : .vPrimary, in: .rect(cornerRadius: Radius.buttonMax))
        }
        .buttonStyle(PressStyle())
    }
}
