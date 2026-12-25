//
//  LargeTitle.swift
//  map-area
//
//  Created by ahmed elhawary on 24/12/2026.
//

import SwiftUI

extension View {
    func largeTitle(_ title: LocalizedStringResource) -> some View {
        navigationTitle(Text(title))
            .toolbar {
                ToolbarItem(placement: .largeTitle) {
                    Text(title)
                        .titleLarge()
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
    }
}
