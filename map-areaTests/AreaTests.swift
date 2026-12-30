//
//  AreaTests.swift
//  map-areaTests
//
//  Created by ahmed elhawary on 30/12/2026.
//

import CoreLocation
import Testing

@testable import map_area

struct AreaTests {
    /// 0.001 degree on each side, closed like the app closes it
    private func square(latitude: Double) -> [CLLocationCoordinate2D] {
        [(0.0, 0.0), (0.0, 0.001), (0.001, 0.001), (0.001, 0.0), (0.0, 0.0)].map {
            CLLocationCoordinate2D(latitude: latitude + $0.0, longitude: 31 + $0.1)
        }
    }

    /// from the wgs84 formulas, so it's not the app checking itself
    private func sides(latitude: Double) -> (width: Double, height: Double) {
        let angle = (latitude + 0.0005) * .pi / 180
        let e2 = 0.00669437999014
        let curve = 1 - e2 * pow(sin(angle), 2)
        let radian = 0.001 * .pi / 180
        return (
            6_378_137 * cos(angle) / curve.squareRoot() * radian,
            6_378_137 * (1 - e2) / pow(curve, 1.5) * radian
        )
    }

    @Test(arguments: [0.0, 30, -34, 60])
    func areaIsRight(latitude: Double) {
        let real = sides(latitude: latitude)
        let area = square(latitude: latitude).squareMeters

        #expect(abs(area / (real.width * real.height) - 1) < 0.001)
    }

    @Test func areaIsTheSameInBothDirections() {
        let square = square(latitude: 30)

        #expect(abs(square.squareMeters - square.reversed().squareMeters) < 0.01)
    }

    @Test func noAreaWithoutCorners() {
        #expect([CLLocationCoordinate2D]().squareMeters == 0)
        #expect(square(latitude: 30).prefix(2).map { $0 }.squareMeters == 0)
    }

    @Test func lengthsAreRight() {
        let real = sides(latitude: 30)
        let lengths = square(latitude: 30).lengths

        #expect(lengths.count == 4)
        #expect(abs(lengths[0] / real.width - 1) < 0.001)
        #expect(abs(lengths[1] / real.height - 1) < 0.001)
    }
}

struct UnitTests {
    @Test func unitsAreRight() {
        #expect(AreaUnit.sqFt.count(in: 100) == 1076)
        #expect(AreaUnit.acre.count(in: 4046.8564224) == 1)
        #expect(AreaUnit.hectare.count(in: 25_000) == 2.5)
        #expect(AreaUnit.feddan.count(in: 4200.8333) == 1)
        #expect(AreaUnit.kirat.count(in: 4200.8333) == 24)
    }

    @Test func countIsRoundedLikeThePrintedNumber() {
        #expect(AreaUnit.m2.count(in: 99.96) == 100)
        #expect(AreaUnit.m2.count(in: 12.34) == 12.3)
        #expect(AreaUnit.acre.count(in: 100) == 0.0247)
    }

    @Test func largeUnitNeedsALargeArea() {
        #expect(UnitSystem.feet.unit(for: 4000) == .sqFt)
        #expect(UnitSystem.feet.unit(for: 5000) == .acre)
        #expect(UnitSystem.feddan.large(for: 4000) == .kirat)
        #expect(UnitSystem.feddan.large(for: 5000) == .feddan)
    }
}
