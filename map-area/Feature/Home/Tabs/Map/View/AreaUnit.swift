//
//  AreaUnit.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

enum AreaUnit: String, Codable {
    case sqFt, acre, m2, hectare, kirat, feddan

    var title: LocalizedStringResource {
        switch self {
        case .sqFt: Strings.sqFt
        case .acre: Strings.acre
        case .m2: Strings.squareMeters
        case .hectare: Strings.hectare
        case .kirat: Strings.kirat
        case .feddan: Strings.feddan
        }
    }

    var squareMeters: Double {
        switch self {
        case .sqFt: 0.09290304
        case .acre: 4046.8564224
        case .m2: 1
        case .hectare: 10_000
        case .kirat: Self.feddan.squareMeters / 24
        case .feddan: 4200.8333
        }
    }

    func digits(for value: Double) -> Int {
        if self == .sqFt || self == .m2 { return value < 100 ? 1 : 0 }
        return value < 1 ? 4 : 2
    }

    /// rounded as it's printed, so the total is the same on a calculator
    func count(in squareMeters: Double) -> Double {
        let value = squareMeters / self.squareMeters
        let scale = pow(10, Double(digits(for: value)))
        return (value * scale).rounded() / scale
    }
}

enum UnitSystem: String, CaseIterable {
    case automatic, feet, hectares, feddan

    var title: LocalizedStringResource {
        switch self {
        case .automatic: Strings.automaticUnits
        case .feet: Strings.feetAndAcres
        case .hectares: Strings.metresAndHectares
        case .feddan: Strings.metresAndFeddan
        }
    }

    private var current: UnitSystem {
        guard self == .automatic else { return self }
        if Locale.current.region == .egypt { return .feddan }
        return Locale.current.measurementSystem == .metric ? .hectares : .feet
    }

    var priceUnits: [AreaUnit] {
        current == .feddan ? [.m2, .kirat, .feddan] : [small, large]
    }

    var small: AreaUnit { current == .feet ? .sqFt : .m2 }

    var large: AreaUnit {
        switch current {
        case .feet: .acre
        case .feddan: .feddan
        default: .hectare
        }
    }

    func large(for squareMeters: Double) -> AreaUnit {
        large == .feddan && squareMeters < large.squareMeters ? .kirat : large
    }

    /// large only when the area is big enough for it
    func unit(for squareMeters: Double) -> AreaUnit {
        squareMeters >= large.squareMeters ? large : small
    }

    func areaNumber(_ squareMeters: Double, in locale: Locale) -> String {
        let unit = unit(for: squareMeters)
        let value = squareMeters / unit.squareMeters
        let digits = unit == large ? 2 : value < 100 ? 1 : 0
        return value.formatted(
            .number.precision(.fractionLength(digits)).locale(locale)
        )
    }

    var lengthTitle: LocalizedStringResource {
        current == .feet ? Strings.ft : Strings.meters
    }

    func area(_ squareMeters: Double) -> Measurement<UnitArea> {
        Measurement(value: squareMeters, unit: .squareMeters)
            .converted(to: current == .feet ? .squareFeet : .squareMeters)
    }

    func length(_ meters: Double) -> Measurement<UnitLength> {
        Measurement(value: meters, unit: .meters)
            .converted(to: current == .feet ? .feet : .meters)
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
