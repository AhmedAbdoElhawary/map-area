//
//  ProjectExport.swift
//  map-area
//
//  Created by ahmed elhawary on 25/12/2026.
//

import CoreTransferable
import MapKit
import SwiftUI
import UniformTypeIdentifiers

struct ExportMap {
    static let size = CGSize(width: PdfPage.size.width - Gap.s40 * 2, height: 260)

    /// nil without internet, the lines are drawn alone
    var photo: UIImage?
    let shapes: [[CGPoint]]
}

@MainActor extension Project {
    var corners: [[CLLocationCoordinate2D]] {
        shapes.map { $0.map(\.coordinate) }
    }

    var total: Double? {
        guard let price, price > 0 else { return nil }
        guard let priceUnit else { return price }
        return price * priceUnit.count(in: squareMeters)
    }

    private var exportRect: MKMapRect {
        let area = corners[0]
        let rect = MKPolygon(coordinates: area, count: area.count).boundingMapRect
        let size = ExportMap.size
        let scale = max(rect.width / size.width, rect.height / size.height) * 1.4
        return MKMapRect(
            x: rect.midX - size.width * scale / 2,
            y: rect.midY - size.height * scale / 2,
            width: size.width * scale,
            height: size.height * scale
        )
    }

    func drawnMap() -> ExportMap {
        let rect = exportRect
        let scale = ExportMap.size.width / rect.width
        return ExportMap(
            shapes: corners.map {
                $0.map(MKMapPoint.init).map {
                    CGPoint(x: ($0.x - rect.minX) * scale, y: ($0.y - rect.minY) * scale)
                }
            }
        )
    }

    func photoMap(isSatellite: Bool) async -> ExportMap? {
        let options = MKMapSnapshotter.Options()
        if isSatellite {
            options.preferredConfiguration = MKImageryMapConfiguration()
        } else {
            let standard = MKStandardMapConfiguration()
            standard.pointOfInterestFilter = .excludingAll
            options.preferredConfiguration = standard
        }
        let rect = exportRect
        /// satellite can't zoom closer than 2, so small yards take half the size and grow
        let isSmall = rect.width / ExportMap.size.width < 2
        let zoom: CGFloat = isSatellite && isSmall ? 2 : 1
        options.size = CGSize(
            width: ExportMap.size.width / zoom,
            height: ExportMap.size.height / zoom
        )
        options.mapRect = rect
        options.traitCollection = UITraitCollection {
            /// the white lines don't show on the light map
            $0.userInterfaceStyle = .dark
            $0.displayScale = 3
        }

        let snapshotter = MKMapSnapshotter(options: options)
        /// or share stays disabled when the internet is too slow
        let timeout = Task {
            try await Task.sleep(for: .seconds(10))
            snapshotter.cancel()
        }
        defer { timeout.cancel() }

        guard let map = try? await snapshotter.start() else { return nil }
        return ExportMap(
            photo: map.image,
            shapes: corners.map {
                $0.map(map.point(for:)).map { CGPoint(x: $0.x * zoom, y: $0.y * zoom) }
            }
        )
    }
}

/// the file is made when the user shares, not on every letter they type
nonisolated struct PdfFile: Transferable {
    let make: @MainActor @Sendable () throws -> URL

    static var transferRepresentation: some TransferRepresentation {
        FileRepresentation(exportedContentType: .pdf) {
            SentTransferredFile(try await $0.make())
        }
    }
}
