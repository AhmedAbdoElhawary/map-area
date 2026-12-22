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
    var camera: MapCamera?
    /// corners on the screen
    private(set) var points: [CGPoint] = []
    /// this for when tap on pin without it, it move directly the pin to your closer fingure tapped
    /// means if the pin in 10 and you tap in 14 wil jump without any animation the pin to 14, so this makes the pin move with your fingure from the begin
    private var grabOffset: CGSize?

    var pinThatHoldingIndex: Int?
    var allowClosingArea: Bool { !isAreaClosed && corners.count > 2 }

    var isAreaClosed: Bool {
        guard corners.count > 2, let first = corners.first,
            let last = corners.last
        else { return false }

        return first.latitude == last.latitude
            && first.longitude == last.longitude
    }

    var highlightedIndex: Int? {
        if let i = pinThatHoldingIndex { return i }
        if isAreaClosed { return nil }
        return points.count - 1
    }

    func updatePoints(proxy: MapProxy) {
        let newPoints = corners.compactMap { proxy.convert($0, to: .local) }
        /// map can fail to convert for a frame, keep the old points or the area blinks
        if newPoints.count == corners.count { points = newPoints }
    }

    func length(from index: Int) -> CLLocationDistance {
        corners[index].distance(to: corners[index + 1])
    }

    func addCorner(_ corner: CLLocationCoordinate2D) {
        if isAreaClosed { return }
        corners.append(corner)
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

    func tapMap(at location: CGPoint, proxy: MapProxy) {
        if let point = proxy.convert(location, from: .local) {
            addCorner(point)
            updatePoints(proxy: proxy)
        }
    }

    func tapPin(at index: Int, proxy: MapProxy) {
        guard index == 0, allowClosingArea else { return }
        addCorner(corners[0])
        updatePoints(proxy: proxy)
    }

    func moveCorner(at index: Int, drag: DragGesture.Value, proxy: MapProxy) {
        if grabOffset == nil,
            let pin = proxy.convert(corners[index], to: .global)
        {
            pinThatHoldingIndex = index
            grabOffset = CGSize(
                width: pin.x - drag.location.x,
                height: pin.y - drag.location.y
            )
        }

        let offset = grabOffset ?? .zero
        let location = CGPoint(
            x: drag.location.x + offset.width,
            y: drag.location.y + offset.height
        )

        guard let point = proxy.convert(location, from: .global) else {
            return
        }

        /// closed area has the first corner twice, move both or it opens again
        if isAreaClosed, index == 0 || index == corners.count - 1 {
            corners[0] = point
            corners[corners.count - 1] = point
        } else {
            corners[index] = point
        }
        updatePoints(proxy: proxy)
    }

    func endDrag() {
        grabOffset = nil
        pinThatHoldingIndex = nil
    }
}

extension CLLocationCoordinate2D {
    fileprivate func distance(to other: CLLocationCoordinate2D)
        -> CLLocationDistance
    {
        MKMapPoint(self).distance(to: MKMapPoint(other))
    }
}
