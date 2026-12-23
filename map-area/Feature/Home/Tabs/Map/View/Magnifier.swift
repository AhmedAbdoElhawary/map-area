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
    @State private var photo: UIImage?

    private let size = Size.magnifierx88
    private let zoom: CGFloat = 2.5
    private let distanceFromPin: CGFloat = 72

    var body: some View {
        GeometryReader { screen in
            if let index = vm.pinThatHoldingIndex {
                let pin = vm.points[index]
                let isAbove = pin.y - distanceFromPin - size / 2 > Gap.s8

                ZStack {
                    if let photo {
                        Image(uiImage: photo)
                            .resizable()
                            .frame(
                                width: photo.size.width * zoom,
                                height: photo.size.height * zoom
                            )
                            .offset(
                                x: size / 2 - pin.x * zoom,
                                /// the photo starts from the top of the screen, the pin from the safe area
                                y: size / 2
                                    - (pin.y + screen.safeAreaInsets.top) * zoom
                            )
                            .frame(
                                width: size,
                                height: size,
                                alignment: .topLeading
                            )
                    }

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
        /// one photo is enough, the map doesn't move while dragging the pin
        .onChange(of: vm.pinThatHoldingIndex == nil) { _, isFree in
            photo = isFree ? nil : mapPhoto()
        }
    }

    /// from uikit, swiftui can't take a photo of a map
    private func mapPhoto() -> UIImage? {
        let scenes = UIApplication.shared.connectedScenes
        let window = scenes.compactMap { ($0 as? UIWindowScene)?.keyWindow }.first
        guard let map = window?.firstMap else { return nil }

        return UIGraphicsImageRenderer(bounds: map.bounds).image { _ in
            map.drawHierarchy(in: map.bounds, afterScreenUpdates: false)
        }
    }
}

extension UIView {
    fileprivate var firstMap: MKMapView? {
        self as? MKMapView ?? subviews.lazy.compactMap(\.firstMap).first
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
