//
//  ProjectDetails.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import MapKit
import SwiftData
import SwiftUI

/// swiftdata models are not on the main actor on their own
@MainActor extension Project {
    var hasAllDetails: Bool {
        address != nil && satellitePhoto != nil && standardPhoto != nil
    }

    /// needs the internet, what fails stays nil for the next time
    func loadDetails() async {
        let shapes = shapes
        guard let corners = shapes.first?.map(\.coordinate) else { return }
        let rect = MKPolygon(coordinates: corners, count: corners.count)
            .boundingMapRect

        if satellitePhoto == nil || standardPhoto == nil {
            let standardMap = MKStandardMapConfiguration()
            standardMap.pointOfInterestFilter = .excludingAll

            let satellite = await photo(of: shapes, in: rect, MKImageryMapConfiguration())
            let standard = await photo(of: shapes, in: rect, standardMap)
            /// deleted or changed while the photos were loading
            guard modelContext != nil, shapes == self.shapes else { return }
            satellitePhoto = satellite
            standardPhoto = standard
        }

        if address == nil {
            let center = MKMapPoint(x: rect.midX, y: rect.midY).coordinate
            let location = CLLocation(latitude: center.latitude, longitude: center.longitude)
            let place = await Self.place(at: location)
            guard modelContext != nil, let place else { return }
            address = place.short
            fullAddress = place.full
        }
    }

    private static func place(at location: CLLocation) async -> (short: String, full: String?)? {
        if #available(iOS 26, *) {
            guard let place = try? await MKReverseGeocodingRequest(location: location)?.mapItems.first
            else { return nil }
            let short = place.address?.shortAddress ?? place.addressRepresentations?.cityName
            return (short ?? "", place.address?.fullAddress)
        }

        guard let place = try? await CLGeocoder().reverseGeocodeLocation(location).first
        else { return nil }
        let parts = [place.name, place.locality, place.country].compactMap { $0 }
        return (place.name ?? place.locality ?? "", parts.joined(separator: ", "))
    }

    private func photo(
        of shapes: [[Corner]],
        in rect: MKMapRect,
        _ style: MKMapConfiguration
    ) async -> Data? {
        let side = max(rect.width, rect.height) * 1.4
        let size = CGSize(width: Size.thumbx72, height: Size.thumbx72)

        let options = MKMapSnapshotter.Options()
        options.preferredConfiguration = style
        options.size = size
        options.mapRect = MKMapRect(
            x: rect.midX - side / 2,
            y: rect.midY - side / 2,
            width: side,
            height: side
        )
        options.traitCollection = UITraitCollection {
            /// the white lines don't show on the light map
            $0.userInterfaceStyle = .dark
            $0.displayScale = 3
        }

        guard let map = try? await MKMapSnapshotter(options: options).start()
        else { return nil }

        let renderer = ImageRenderer(
            content: Image(uiImage: map.image)
                .overlay {
                    AreaLines(
                        shapes: shapes.map { $0.map { map.point(for: $0.coordinate) } },
                        isWrong: false
                    )
                }
                .frame(width: size.width, height: size.height)
        )
        renderer.scale = 3
        return renderer.uiImage?.jpegData(compressionQuality: 0.9)
    }
}
