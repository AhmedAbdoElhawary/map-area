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
    @State private var vm = MapViewModel()

    var body: some View {
        MapReader { proxy in
            Map(position: $vm.position) {
                /// normal line
                ShadowLine(
                    coordinates: vm.corners,
                    lineWidth: Stroke.s2
                )

                if vm.isAreaClosed {
                    ShadowLine(
                        coordinates: vm.corners,
                        lineWidth: Stroke.s6,
                        dash: [Stroke.s1o5, Stroke.s4],
                        withShadow: false,
                    )
                }

                /// dash line
                if let dash = vm.closingLine {

                    ShadowLine(
                        coordinates: [dash.first, dash.last],
                        lineWidth: Stroke.s1o5,
                        dash: [3, 3]
                    )
                }

                ForEach(Array(vm.lineLength.enumerated()), id: \.offset) {
                    _,
                    side in
                    Annotation("", coordinate: side.coordinate) {
                        LengthTag(meters: side.metres)
                    }
                }

                ForEach(vm.corners.enumerated(), id: \.offset) { index, value in
                    Annotation("", coordinate: value) {
                        let isLastOne =
                            index == vm.corners.count - 1 && !vm.isAreaClosed

                        CornerPin(makeItGold: isLastOne)
                            .padding(5)
                            .overlay {
                                /// alwayes white not affaicted with the theme
                                if vm.allowClosingArea, index == 0 {
                                    Circle().strokeBorder(
                                        .white,
                                        lineWidth: Stroke.s2
                                    )
                                } else if isLastOne {
                                    Circle().fill(.vGold.opacity(0.3))
                                }

                            }

                    }

                }
            }
            .highPriorityGesture(
                SpatialTapGesture().onEnded { tap in
                    vm.highPriorityTap(tap: tap, proxy: proxy)
                }
            )
            .task {
                await vm.moveToUserLocation()
            }
        }
    }
}

private struct ShadowLine: MapContent {
    let coordinates: [CLLocationCoordinate2D]
    let lineWidth: CGFloat
    var dash: [CGFloat] = []
    var withShadow: Bool = false
    var body: some MapContent {
        if withShadow {
            ForEach([6, 4, 2] as [CGFloat], id: \.self) { spread in
                MapPolyline(coordinates: coordinates)
                    .stroke(
                        .gray.opacity(0.1),
                        style: StrokeStyle(
                            lineWidth: lineWidth + spread,
                            dash: dash
                        )
                    )
            }
        }
        MapPolyline(coordinates: coordinates)
            .stroke(
                .vMapLine,
                style: StrokeStyle(lineWidth: lineWidth, dash: dash)
            )
    }
}
private struct CornerPin: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var isShown = false
    var makeItGold: Bool = false
    var body: some View {
        Image.stake
            .symbolRenderingMode(.palette)
            .foregroundStyle(.vStakeRing, makeItGold ? .vGold : .vStakeFill)
            .shadow(
                color: .black.opacity(0.5),
                radius: 5
            )

            .scaleEffect(isShown || reduceMotion ? 1 : 0.3)
            .opacity(isShown ? 1 : 0)
            /// not onAppear, the first pin loads slow and skips the animation
            /// map ignores withAnimation on new annotations, so the pin animates itself

            .task {
                withAnimation(
                    Motion.resolved(Motion.lift, reduce: reduceMotion)
                ) {
                    isShown = true
                }
            }
    }
}

private struct LengthTag: View {
    let meters: CLLocationDistance

    var body: some View {
        Text(
            Measurement(value: meters, unit: UnitLength.meters).converted(
                to: .feet
            ),
            format: .measurement(
                width: .abbreviated,
                usage: .asProvided,
                numberFormatStyle: .number.precision(.fractionLength(1))
            )
        )
        .mapTag()
        .textCase(.uppercase)
        .padding(.horizontal, Gap.s6)
        .padding(.vertical, Gap.s4)
        .background(.vTagBg, in: .rect(cornerRadius: Radius.tagx2))
        .shadow(radius: 5)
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
