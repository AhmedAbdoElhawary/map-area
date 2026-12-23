//
//  AreaUnit.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

enum AreaUnit: String {
    case sqFt, m2

    var areaTitle: LocalizedStringResource {
        self == .sqFt ? Strings.sqFt : Strings.squareMeters
    }

    var lengthTitle: LocalizedStringResource {
        self == .sqFt ? Strings.ft : Strings.meters
    }

    func area(_ squareMeters: Double) -> Measurement<UnitArea> {
        Measurement(value: squareMeters, unit: .squareMeters)
            .converted(to: self == .sqFt ? .squareFeet : .squareMeters)
    }

    func length(_ meters: Double) -> Measurement<UnitLength> {
        Measurement(value: meters, unit: .meters)
            .converted(to: self == .sqFt ? .feet : .meters)
    }
}

extension Text {
    init<U: Dimension>(_ measurement: Measurement<U>, digits: Int) {
        self.init(
            measurement,
            format: .measurement(
                width: .abbreviated,
                usage: .asProvided,
                numberFormatStyle: .number.precision(.fractionLength(digits))
            )
        )
    }
}
