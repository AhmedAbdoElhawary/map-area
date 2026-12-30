//
//  MapViewModel.swift
//  map-area
//
//  Created by ahmed elhawary on 22/12/2026.
//

import MapKit
import Observation
import SwiftData
import SwiftUI

struct Drawing {
    /// first one is the area, the rest are cut-outs
    var shapes: [[CLLocationCoordinate2D]] = [[]]
    /// shapes on the screen
    var points: [[CGPoint]] = [[]]
    var isCutting = false
}

/// a drawing the user didn't save before leaving the app
private struct Draft: Codable {
    let shapes: [[Corner]]
    let isCutting: Bool
    let projectID: PersistentIdentifier?
}

@Observable
final class MapViewModel {
    private(set) var drawing = Drawing()
    private var history: [Drawing] = []
    var message: LocalizedStringResource?
    var isLocationAlertShown = false
    var isCloseAlertShown = false
    var isNameAlertShown = false
    var exportedProject: Project?

    /// nil until the drawing is saved
    private(set) var project: Project?
    private var closesAfterSave = false
    private var exportsAfterSave = false
    private var onClose: (() -> Void)?

    var position = startPosition(
        at: draft?.shapes[0].first?.coordinate
            ?? CLLocationCoordinate2D(latitude: 30.0444, longitude: 31.2357)
    )

    var visibleRect: MKMapRect?
    var camera: MapCamera?
    /// this for when tap on pin without it, it move directly the pin to your closer fingure tapped
    /// means if the pin in 10 and you tap in 14 wil jump without any animation the pin to 14, so this makes the pin move with your fingure from the begin
    private var grabOffset: CGSize?
    private var isDragging = false

    var pinThatHoldingIndex: Int?
    /// the shape we draw now, a cut-out is always the last one
    private var current: Int { drawing.isCutting ? drawing.shapes.count - 1 : 0 }
    private(set) var corners: [CLLocationCoordinate2D] {
        get { drawing.shapes[current] }
        set { drawing.shapes[current] = newValue }
    }
    var points: [CGPoint] { drawing.points[current] }

    var isEmpty: Bool { drawing.shapes[0].isEmpty }
    var canUndo: Bool { !history.isEmpty && pinThatHoldingIndex == nil }
    var canCut: Bool { drawing.isCutting || (isAreaClosed && warning == nil) }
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
        let newPoints = drawing.shapes.map { shape in
            shape.compactMap { proxy.convert($0, to: .local) }
        }
        /// map can fail to convert for a frame, keep the old points or the area blinks
        if newPoints.map(\.count) == drawing.shapes.map(\.count) {
            drawing.points = newPoints
        }
    }

    func length(from index: Int) -> CLLocationDistance {
        corners[index].distance(to: corners[index + 1])
    }

    private func addCorner(_ corner: CLLocationCoordinate2D) {
        if isAreaClosed { return }
        remember()
        corners.append(corner)
    }

    func moveToUserLocation() async {
        guard let location = await userLocation(),
            !position.positionedByUser, isEmpty
        else { return }

        withAnimation { position = Self.startPosition(at: location) }
    }

    func tapLocate() async {
        guard let location = await userLocation() else {
            isLocationAlertShown =
                CLLocationManager().authorizationStatus == .denied
            return
        }

        withAnimation {
            position = .camera(
                MapCamera(
                    centerCoordinate: location,
                    /// min, so it never zooms out
                    distance: min(camera?.distance ?? 300, 300)
                )
            )
        }
    }
    
    func move(to place: MKLocalSearchCompletion) async {
        let search = MKLocalSearch(request: .init(completion: place))
        guard let response = try? await search.start() else { return }

        withAnimation { position = .region(response.boundingRegion) }
    }
    
    func centerShape() {
        let corners = drawing.shapes[0]
        guard !corners.isEmpty, let camera, let visibleRect else { return }
    
        let shape = MKPolygon(coordinates: corners, count: corners.count)
            .boundingMapRect
        let part = max(
            shape.width / visibleRect.width,
            shape.height / visibleRect.height
        )
    
        withAnimation {
            /// good size already, or one corner that has no size, so keep the zoom
            if part == 0 || (0.15...0.8).contains(part) {
                position = .camera(
                    MapCamera(
                        centerCoordinate: MKMapPoint(x: shape.midX, y: shape.midY)
                            .coordinate,
                        distance: camera.distance,
                        heading: camera.heading,
                        pitch: camera.pitch
                    )
                )
            } else {
                position = .rect(
                    shape.insetBy(dx: -shape.width / 3, dy: -shape.height / 3)
                )
            }
        }
    }
    
    /// the map centers in the space above the sheet, so it jumps when the sheet changes
    func keepMapStill(insetChange: CGFloat, proxy: MapProxy) {
        guard let camera,
            let center = proxy.convert(camera.centerCoordinate, to: .local),
            let newCenter = proxy.convert(
                CGPoint(x: center.x, y: center.y - insetChange / 2),
                from: .local
            )
        else { return }

        let newCamera = MapCamera(
            centerCoordinate: newCenter,
            distance: camera.distance,
            heading: camera.heading,
            pitch: camera.pitch
        )
        self.camera = newCamera
        position = .camera(newCamera)
    }

    private func userLocation() async -> CLLocationCoordinate2D? {
        let session = CLServiceSession(authorization: .whenInUse)
        defer { session.invalidate() }

        do {
            /// prefix, or it loops forever when there is no location
            for try await update in CLLocationUpdate.liveUpdates().prefix(20) {
                if update.authorizationDenied { return nil }
                if let location = update.location { return location.coordinate }
            }
        } catch {}
        return nil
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
        if drawing.isCutting, !canCutHere(location) {
            message = Strings.keepCutOutInsideText
            return
        }
        if let point = proxy.convert(location, from: .local) {
            addCorner(point)
            updatePoints(proxy: proxy)
        }
    }

    func tapPin(at index: Int, proxy: MapProxy) {
        guard index == 0, allowClosingArea else { return }
        centerShape()
        addCorner(corners[0])
        updatePoints(proxy: proxy)

        guard drawing.isCutting else { return }
        if warning == nil {
            drawing.isCutting = false
        } else {
            message =
                crossedPoints.isEmpty
                ? Strings.keepCutOutInsideText : Strings.cutOutEdgesCrossText
            undo(proxy: proxy)
        }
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

        /// a tap is not a drag, or undo gets a step that changed nothing
        if !isDragging {
            let moved = hypot(drag.translation.width, drag.translation.height)
            guard moved > 4 else { return }
            isDragging = true
            remember()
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
        isDragging = false
        pinThatHoldingIndex = nil
    }
}

// MARK: - Undo and cut-outs
extension MapViewModel {
    private func remember() { history.append(drawing) }

    func undo(proxy: MapProxy) {
        guard let last = history.popLast() else { return }
        drawing = last
        updatePoints(proxy: proxy)
    }

    func closeProject() {
        /// a closed shape was saved or left on purpose, so undo doesn't bring it back
        if isShapeClosed || project != nil {
            history = []
        } else {
            remember()
        }
        drawing = Drawing()
        project = nil
        onClose?()
        onClose = nil
    }
    
    func startCut() {
        remember()
        drawing.shapes.append([])
        drawing.points.append([])
        drawing.isCutting = true
    }

    func cancelCut() {
        guard drawing.isCutting else { return }
        remember()
        drawing.shapes.removeLast()
        drawing.points.removeLast()
        drawing.isCutting = false
    }

    private func canCutHere(_ location: CGPoint) -> Bool {
        let cutOuts = drawing.points.dropFirst().dropLast()
        return isInside(location, drawing.points[0])
            && !cutOuts.contains { isInside(location, $0) }
    }

    private func isInside(_ point: CGPoint, _ shape: [CGPoint]) -> Bool {
        Path { $0.addLines(shape) }.contains(point)
    }
}

// MARK: - Saved projects
extension MapViewModel {
    var isShapeClosed: Bool { drawing.isCutting || isAreaClosed }
    var isSaved: Bool { project?.shapes == closedShapes }

    private var closedShapes: [[Corner]] {
        ([0] + closedCutOuts).map { drawing.shapes[$0].map(Corner.init) }
    }

    func open(_ project: Project, onClose: @escaping () -> Void) {
        self.project = project
        self.onClose = onClose
        history = []
        drawing = Drawing(
            shapes: project.shapes.map { $0.map(\.coordinate) },
            /// the map fills them once it moves to the area
            points: project.shapes.map { _ in [] }
        )
    }

    func tapClose() {
        if isShapeClosed, !isSaved {
            isCloseAlertShown = true
        } else {
            closeProject()
        }
    }

    func tapExport(in context: ModelContext) {
        if isSaved {
            exportedProject = project
        } else {
            tapSave(thenExport: true, in: context)
        }
    }

    func tapSave(
        thenClose: Bool = false,
        thenExport: Bool = false,
        in context: ModelContext
    ) {
        closesAfterSave = thenClose
        exportsAfterSave = thenExport
        if let project {
            save(as: project.name, in: context)
        } else {
            isNameAlertShown = true
        }
    }

    func save(as name: String, in context: ModelContext) {
        guard let area else { return }
        let project = project ?? Project(name: name)
        project.shapes = closedShapes
        project.squareMeters = area
        project.date = .now
        /// the old photos have the old shape
        project.satellitePhoto = nil
        project.standardPhoto = nil
        context.insert(project)
        try? context.save()

        self.project = project
        Task { await project.loadDetails() }
        if exportsAfterSave { exportedProject = project }
        if closesAfterSave { closeProject() }
    }
}

// MARK: - Unfinished drawing
extension MapViewModel {
    private static let draftKey = "draft"

    private static var draft: Draft? {
        UserDefaults.standard.data(forKey: draftKey)
            .flatMap { try? JSONDecoder().decode(Draft.self, from: $0) }
    }

    /// ios closes the app in the background without telling it
    func keepDraft() {
        /// the map is not ready, so the old one is not back yet
        if camera == nil { return }
        guard !isEmpty, drawing.isCutting || !isSaved else {
            UserDefaults.standard.removeObject(forKey: Self.draftKey)
            return
        }

        let draft = Draft(
            shapes: drawing.shapes.map { $0.map(Corner.init) },
            isCutting: drawing.isCutting,
            projectID: project?.id
        )
        UserDefaults.standard.set(try? JSONEncoder().encode(draft), forKey: Self.draftKey)
    }

    func restoreDraft(in context: ModelContext) {
        guard isEmpty, let draft = Self.draft else { return }
        /// or it comes back again after the user closes it
        UserDefaults.standard.removeObject(forKey: Self.draftKey)

        /// not model(for:), it crashes if the project was deleted
        let projects = try? context.fetch(FetchDescriptor<Project>())
        project = projects?.first { $0.id == draft.projectID }
        drawing = Drawing(
            shapes: draft.shapes.map { $0.map(\.coordinate) },
            points: draft.shapes.map { _ in [] },
            isCutting: draft.isCutting
        )
    }
}

// MARK: - Area and crossed lines
extension MapViewModel {
    /// square meters, without the cut-outs
    var area: Double? {
        guard isShapeClosed, warning == nil else {
            return nil
        }
        return drawing.shapes[0].squareMeters - cutOutsArea
    }

    var cutOutsArea: Double {
        closedCutOuts.map(cutOutArea).reduce(0, +)
    }

    var perimeter: CLLocationDistance {
        drawing.shapes[0].lengths.reduce(0, +)
    }

    /// the last one is still open while cutting
    var closedCutOuts: Range<Int> {
        1..<(drawing.isCutting ? current : drawing.shapes.count)
    }

    func cutOutArea(at index: Int) -> Double {
        drawing.shapes[index].squareMeters
    }

    func cutOutCenter(at index: Int) -> CGPoint {
        let corners = drawing.points[index].dropLast()
        let count = CGFloat(corners.count)
        return CGPoint(
            x: corners.map(\.x).reduce(0, +) / count,
            y: corners.map(\.y).reduce(0, +) / count
        )
    }

    var warning: LocalizedStringResource? {
        if !crossedPoints.isEmpty { return Strings.twoEdgesCrossText }

        let cutOuts = drawing.points.dropFirst().filter { !$0.isEmpty }
        let isOutside = cutOuts.contains { !isInside($0[0], drawing.points[0]) }
        /// a cut-out around another one takes its area two times
        let isAround = cutOuts.indices.contains { i in
            cutOuts.indices.contains { j in
                i != j && isInside(cutOuts[i][0], cutOuts[j])
            }
        }
        return isOutside || isAround ? Strings.keepCutOutInsideText : nil
    }

    /// corners of every two lines that cross each other
    var crossedPoints: Set<CGPoint> {
        let lines = drawing.points.flatMap { zip($0, $0.dropFirst()) }
        var crossed: Set<CGPoint> = []

        for (i, one) in lines.enumerated() {
            for two in lines.dropFirst(i + 1) where isCrossing(one, two) {
                crossed.formUnion([one.0, one.1, two.0, two.1])
            }
        }
        return crossed
    }

    /// two lines cross when each one has the ends of the other on its two sides
    private func isCrossing(
        _ one: (CGPoint, CGPoint),
        _ two: (CGPoint, CGPoint)
    ) -> Bool {
        side(one, two.0) * side(one, two.1) < 0
            && side(two, one.0) * side(two, one.1) < 0
    }

    private func side(_ line: (CGPoint, CGPoint), _ point: CGPoint) -> CGFloat {
        (line.1.x - line.0.x) * (point.y - line.0.y)
            - (line.1.y - line.0.y) * (point.x - line.0.x)
    }
}

extension [CLLocationCoordinate2D] {
    var squareMeters: Double {
        guard let first else { return 0 }
        let start = MKMapPoint(first)
        let corners = map(MKMapPoint.init)
        var sum = 0.0

        for (a, b) in zip(corners, corners.dropFirst()) {
            sum += (a.x - start.x) * (b.y - start.y)
            sum -= (b.x - start.x) * (a.y - start.y)
        }
        /// not MKMetersPerMapPointAtLatitude, it makes the area 0.5% smaller
        let width = first.distance(to: MKMapPoint(x: start.x + 1000, y: start.y).coordinate)
        let height = first.distance(to: MKMapPoint(x: start.x, y: start.y + 1000).coordinate)
        return abs(sum) / 2 * (width / 1000) * (height / 1000)
    }

    var lengths: [CLLocationDistance] {
        zip(self, dropFirst()).map { $0.distance(to: $1) }
    }
}

extension CLLocationCoordinate2D {
    func distance(to other: CLLocationCoordinate2D)
        -> CLLocationDistance
    {
        /// not MKMapPoint, for it the earth is a ball and it's off by up to 0.7%
        CLLocation(latitude: latitude, longitude: longitude).distance(
            from: CLLocation(latitude: other.latitude, longitude: other.longitude)
        )
    }
}
