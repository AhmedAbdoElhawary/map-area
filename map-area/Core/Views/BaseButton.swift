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
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                icon
                    .foregroundStyle(.vOnPrimary)

                Text(title)
                    .calloutStrong(color: .vOnPrimary)
            }
            .padding(.horizontal, Gap.s24)
            .padding(.vertical, Gap.s16)
            .frame(maxWidth:infiniteWidth ? .infinity : nil)
            .background(.vPrimary, in: .rect(cornerRadius: Radius.buttonMax))
        }
        .buttonStyle(PressStyle())
    }
}
