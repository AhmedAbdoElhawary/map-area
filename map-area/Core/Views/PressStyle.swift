//
//  PressStyle.swift
//  map-area
//
//  Created by ahmed elhawary on 21/12/2026.
//

import SwiftUI

struct PressStyle: ButtonStyle{

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(configuration.isPressed ? 0.75 : 1)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}
