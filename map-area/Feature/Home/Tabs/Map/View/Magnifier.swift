//
//  Magnifier.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import MapKit
import SwiftUI

struct MapMagnifier: View {
    let vm: MapViewModel

    private let size = Size.magnifierx88
    /// bigger than the circle, to hide the Legal label of the map
    private let mapSize = Size.magnifierx88 * 2
    private let zoom: CGFloat = 2.5
    private let distanceFromPin: CGFloat = 72

    var body: some View {
        GeometryReader { screen in
            if let index = vm.pinThatHoldingIndex, let camera = vm.camera {
                let pin = vm.points[index]
                let isAbove = pin.y - distanceFromPin - size / 2 > Gap.s8
                let screenHeight =
                    screen.size.height + screen.safeAreaInsets.top
                    + screen.safeAreaInsets.bottom

                ZStack {
                    Map(
                        position: .constant(
                            .camera(
                                MapCamera(
                                    centerCoordinate: vm.corners[index],
                                    /// small map shows the same ground as the big one, so the height matters too
                                    distance: camera.distance / zoom
                                        * (mapSize / screenHeight),
                                    heading: camera.heading,
                                    pitch: camera.pitch
                                )
                            )
                        ),
                        interactionModes: []
                    )
                    .mapStyle(.standard(elevation: .realistic))
                    .frame(width: mapSize, height: mapSize)
                    .frame(width: size, height: size)

                    AreaLines(
                        shapes: vm.drawing.points.map { shape in
                            shape.map {
                                CGPoint(
                                    x: ($0.x - pin.x) * zoom + size / 2,
                                    y: ($0.y - pin.y) * zoom + size / 2
                                )
                            }
                        },
                        isWrong: vm.warning != nil
                    )

                    Crosshair()

                    CornerPin(color: .vGold)
                }
                .frame(width: size, height: size)
                .clipShape(.circle)
                .overlay {
                    Circle().stroke(.vMapLine, lineWidth: Stroke.s4)
                }
                .overlay(alignment: isAbove ? .bottom : .top) {
                    Capsule()
                        .fill(.vMapLine)
                        .frame(width: 3, height: 9)
                        .offset(y: isAbove ? 10 : -10)
                }
                .shadow(.float)
                .position(
                    x: min(
                        max(pin.x, size / 2 + Gap.s8),
                        screen.size.width - size / 2 - Gap.s8
                    ),
                    y: pin.y + (isAbove ? -distanceFromPin : distanceFromPin)
                )
                .transition(.opacity)
            }
        }
        /// the delay, or it flashes when tap on the first pin to close the area
        .animation(
            .easeOut(duration: 0.12)
                .delay(vm.pinThatHoldingIndex == nil ? 0 : 0.15),
            value: vm.pinThatHoldingIndex
        )
        .allowsHitTesting(false)
    }
}

private struct Crosshair: View {
    var body: some View {
        ForEach([0, 90, 180, 270], id: \.self) { angle in
            Rectangle()
                .fill(.vInk)
                .frame(width: Stroke.s1o5, height: 12)
                .offset(y: -19)
                .rotationEffect(.degrees(Double(angle)))
        }
    }
}
