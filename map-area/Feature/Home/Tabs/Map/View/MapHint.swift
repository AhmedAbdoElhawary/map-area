//
//  MapHint.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import MapKit
import SwiftUI

struct MapHint: View {
    let vm: MapViewModel

    var body: some View {
        Group {
            if let error = vm.message ?? vm.warning {
                Text(error)
                    .footnoteMedium(color: .vSurface)
                    .hintPadding()
                    .background(.vDanger, in: .rect(cornerRadius: Radius.controlx16))
            } else if let area = vm.area {
                Text(
                    Measurement(value: area, unit: UnitArea.squareMeters)
                        .converted(to: .squareFeet),
                    format: .measurement(
                        width: .abbreviated,
                        usage: .asProvided,
                        numberFormatStyle: .number.precision(.fractionLength(0))
                    )
                )
                .footnoteMedium()
                .hintPadding()
                .modifier(MapGlass(radius: Radius.controlx16))
            }
        }
        .frame(maxWidth: 270, alignment: .leading)
        .allowsHitTesting(false)
        .task(id: vm.message) {
            try? await Task.sleep(for: .seconds(2.2))
            if !Task.isCancelled { vm.message = nil }
        }
    }
}

extension View {
    fileprivate func hintPadding() -> some View {
        padding(.horizontal, Gap.s12).padding(.vertical, Gap.s8)
    }
}
