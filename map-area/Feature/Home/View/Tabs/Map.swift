//
//  Map.swift
//  map-area
//
//  Created by ahmed elhawary on 21/12/2026.
//

import MapKit
import SwiftUI

struct MapView: View {
    @State private var showSheet = true
    @State private var corners: [CLLocationCoordinate2D] = []
    @State private var position = startPosition(at: CLLocationCoordinate2D(latitude: 30.0444, longitude: 31.2357))
    
    var body: some View {
        MapReader { proxy in
            Map(position: $position) {
                /// normal line
                MapPolyline(coordinates: corners)
                    .stroke(.vMapLine, lineWidth: Stroke.boundaryx2)

                /// dash line
                if corners.count > 2, let first = corners.first, let last = corners.last {
                    MapPolyline(coordinates: [last, first])
                        .stroke(.vMapLine, style: StrokeStyle(lineWidth: Stroke.markx1o5, dash: [5, 5]))
                }
                
                ForEach(corners.indices.dropLast(), id: \.self) { index in
                    let start = corners[index], end = corners[index + 1]

                    Annotation("", coordinate: start.midpoint(to: end)) {
                        LengthTag(meters: start.distance(to: end))
                    }
                }
                
                ForEach(corners.indices, id: \.self) { index in
                    Annotation("", coordinate: corners[index]) {
                        CornerPin()
                    }
                }
            }
            .highPriorityGesture(
                SpatialTapGesture().onEnded { tap in
                    let isOnPin = corners.contains { corner in
                        guard let pin = proxy.convert(corner, to: .local) else { return false }
                        return hypot(pin.x - tap.location.x, pin.y - tap.location.y) < Size.tapx44 / 2
                    }
                    if isOnPin { return }

                    if let point = proxy.convert(tap.location, from: .local) {
                        corners.append(point)
                    }
                }
            )
            .task {
                await moveToUserLocation()
            }
        }
     

    }

    private func moveToUserLocation() async {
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

    private static func startPosition(at center: CLLocationCoordinate2D) -> MapCameraPosition {
        .region(MKCoordinateRegion(center: center, latitudinalMeters: 500, longitudinalMeters: 500))
    }

    
}

private struct CornerPin: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var isShown = false

    var body: some View {
        Image.cornerFill
            .scaleEffect(isShown || reduceMotion ? 1 : 0.3)
            .opacity(isShown ? 1 : 0)
            /// not onAppear, the first pin loads slow and skips the animation
            /// map ignores withAnimation on new annotations, so the pin animates itself

            .task {
                withAnimation(Motion.resolved(Motion.lift, reduce: reduceMotion)) {
                    isShown = true
                }
            }
    }
}

private struct LengthTag: View {
    let meters: CLLocationDistance

    var body: some View {
        Text(
            Measurement(value: meters, unit: UnitLength.meters).converted(to: .feet),
            format: .measurement(width: .abbreviated, usage: .asProvided, numberFormatStyle: .number.precision(.fractionLength(1)))
        )
        .mapTag()
        .textCase(.uppercase)
        .padding(.horizontal, Gap.s6)
        .padding(.vertical, Gap.s4)
        .background(.vTagBg, in: .rect(cornerRadius: Radius.tagx2))
    }
}

private struct BottomSheet: View {
    var body: some View {
        VStack(alignment: .leading) {
            Text(Strings.backyardLawn)
                .overline(color: .vInkMuted)

            HStack(alignment: .bottom) {
                Text("4,820")
                    .displayL()

                Text(Strings.sqFt)
                    .unit()
                    .padding(.bottom, Gap.s4)

                Spacer()

                AreaUnitPicker()
            }

            HStack {
                Card(title: Strings.perimeter, value: "298 ft")
                Card(title: Strings.poolCutOut, value: "-5144 sq ft")
                Card(title: Strings.sides, value: "5")
            }

            Spacer()

            BaseButton(
                icon: Image.add,
                title: Strings.createQuotePdf,
                infiniteWidth: true,
            ) {

            }

        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .topLeading
        )
        .padding(Gap.s20)

        .presentationDetents([.height(202), .medium, .large])
        .presentationBackgroundInteraction(.enabled(upThrough: .medium))
        .interactiveDismissDisabled()
    }
}

private struct Card: View {
    let title: LocalizedStringResource
    let value: LocalizedStringResource

    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .caption()

            Text(value)
                .value()
        }
        .padding(.horizontal, Gap.s12)
        .padding(.vertical, Gap.s8)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background(.vFillMuted, in: .rect(cornerRadius: Radius.tilex14))
    }
}

enum AreaUnit { case sqFt, m2 }

struct AreaUnitPicker: View {
    @State private var unit = AreaUnit.sqFt

    var body: some View {
        Picker("", selection: $unit) {
            Text(Strings.sqFt).tag(AreaUnit.sqFt)

            Text(Strings.squareMeters).tag(AreaUnit.m2)

        }
        .pickerStyle(.segmented)
        .controlSize(.large)
        .frame(width: 140)
    }
}

private extension CLLocationCoordinate2D {
    func distance(to other: CLLocationCoordinate2D) -> CLLocationDistance {
        MKMapPoint(self).distance(to: MKMapPoint(other))
    }

    func midpoint(to other: CLLocationCoordinate2D) -> CLLocationCoordinate2D {
        let a = MKMapPoint(self), b = MKMapPoint(other)
        return MKMapPoint(x: (a.x + b.x) / 2, y: (a.y + b.y) / 2).coordinate
    }
}
