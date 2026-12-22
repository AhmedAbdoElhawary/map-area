//
//  MapViewModel.swift
//  map-area
//
//  Created by ahmed elhawary on 22/12/2026.
//

import MapKit
import Observation
import SwiftUI

@Observable
final class MapViewModel {
    var showSheet = true
    private(set) var corners: [CLLocationCoordinate2D] = []
    var position = startPosition(
        at: CLLocationCoordinate2D(latitude: 30.0444, longitude: 31.2357)
    )

    /// the dash line between first and last
    var closingLine:
        (first: CLLocationCoordinate2D, last: CLLocationCoordinate2D)?
    {
        guard corners.count > 2, let first = corners.first,
            let last = corners.last
        else { return nil }

        return (first, last)
    }

    var lineLength:
        [(coordinate: CLLocationCoordinate2D, metres: CLLocationDistance)]
    {
        return corners.dropLast()
            .enumerated().map { index, value in

                let start = corners[index]
                let end = corners[index + 1]

                return (
                    start.midpoint(to: end),
                    start.distance(to: end)
                )
            }
    }

    func moveToUserLocation() async {
        let session = CLServiceSession(authorization: .whenInUse)
        defer { session.invalidate() }

        do {
            for try await update in CLLocationUpdate.liveUpdates() {
                if update.authorizationDenied { return }
                guard let location = update.location else { continue }

                if !position.positionedByUser && corners.isEmpty {
                    withAnimation {
                        position = Self.startPosition(at: location.coordinate)
                    }
                }
                return
            }
        } catch {}
    }

    private static func startPosition(at center: CLLocationCoordinate2D)
        -> MapCameraPosition
    {
        .region(
            MKCoordinateRegion(
                center: center,
                latitudinalMeters: 500,
                longitudinalMeters: 500
            )
        )
    }

    func highPriorityTap(tap: SpatialTapGesture.Value, proxy: MapProxy) {
        let isOnPin = corners.contains { corner in
            guard let pin = proxy.convert(corner, to: .local) else {
                return false
            }

            return hypot(pin.x - tap.location.x, pin.y - tap.location.y) < Size
                .tapx44 / 2
        }

        if isOnPin { return }

        if let point = proxy.convert(tap.location, from: .local) {
            corners.append(point)
        }
    }

}

extension CLLocationCoordinate2D {
    fileprivate func distance(to other: CLLocationCoordinate2D)
        -> CLLocationDistance
    {
        MKMapPoint(self).distance(to: MKMapPoint(other))
    }

    fileprivate func midpoint(to other: CLLocationCoordinate2D)
        -> CLLocationCoordinate2D
    {
        let a = MKMapPoint(self)
        let b = MKMapPoint(other)
        return MKMapPoint(x: (a.x + b.x) / 2, y: (a.y + b.y) / 2).coordinate
    }
}
