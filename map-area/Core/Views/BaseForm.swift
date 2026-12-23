//
//  BaseForm.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

struct BaseForm<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        Form {
            Group { content }
                .listRowBackground(Color.vSurfaceRaised)
                .listRowSeparatorTint(.vHairline)
        }
        .scrollContentBackground(.hidden)
        .background(.vGround)
    }
}
