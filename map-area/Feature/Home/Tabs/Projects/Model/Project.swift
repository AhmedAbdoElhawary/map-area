//
//  Project.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import CoreLocation
import Foundation
import SwiftData

/// CLLocationCoordinate2D can't be saved
nonisolated struct Corner: Codable, Equatable {
    let latitude: Double
    let longitude: Double

    init(_ corner: CLLocationCoordinate2D) {
        latitude = corner.latitude
        longitude = corner.longitude
    }

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

@Model
final class Project {
    var name: String
    /// first one is the area, the rest are cut-outs
    var shapes: [[Corner]] = []
    var squareMeters = 0.0
    var date = Date.now
    /// nil until the internet gives it
    var address: String?
    var fullAddress: String?
    @Attribute(.externalStorage) var satellitePhoto: Data?
    @Attribute(.externalStorage) var standardPhoto: Data?

    var price: Double?
    /// nil when the price is for the whole area
    var priceUnit: AreaUnit?
    var clientName = ""
    var note = ""

    init(name: String) {
        self.name = name
    }
}

extension [Project] {
    func suggestedName(in locale: Locale) -> String {
        let names = (count + 1...count * 2 + 1).map { number in
            var name = Strings.zone(number)
            /// or it takes the iphone language, not the app one
            name.locale = locale
            return String(localized: name)
        }
        return names.first { !isTaken($0) } ?? names[0]
    }

    func freeName(for name: String) -> String {
        guard isTaken(name) else { return name }

        return (2...count + 1).lazy
            .map { "\(name) \"\($0)\"" }
            .first { !isTaken($0) } ?? name
    }

    private func isTaken(_ name: String) -> Bool {
        contains { $0.name.localizedCaseInsensitiveCompare(name) == .orderedSame }
    }
}
