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
            Map(position: $vm.position)
                .mapStyle(.standard(elevation: .realistic))
                .onMapCameraChange(frequency: .continuous) { _ in
                    vm.updatePoints(proxy: proxy)
                }
                .highPriorityGesture(
                    SpatialTapGesture().onEnded { tap in
                        vm.tapMap(at: tap.location, proxy: proxy)
                    }
                )
                /// not map content, the map redraws its lines late and they lag behind the pin
                .overlay {
                    AreaLayer(vm: vm, proxy: proxy)
                }
                .task {
                    await vm.moveToUserLocation()
                }
        }
    }
}

private struct AreaLayer: View {
    let vm: MapViewModel
    let proxy: MapProxy
    @GestureState private var isFingerDown = false

    var body: some View {
        let points = vm.points

        ZStack {
            AreaLines(points: points, isClosed: vm.isAreaClosed)

            ForEach(points.indices.dropLast(), id: \.self) { index in
                LengthTag(meters: vm.length(from: index))
                    .position(
                        x: (points[index].x + points[index + 1].x) / 2,
                        y: (points[index].y + points[index + 1].y) / 2
                    )
                    .allowsHitTesting(false)
            }

            ForEach(points.indices, id: \.self) { index in
                let isLastOne = index == points.count - 1 && !vm.isAreaClosed

                CornerPin(makeItGold: isLastOne)
                    .padding(5)
                    .overlay {
                        if vm.allowClosingArea, index == 0 {
                            Circle().strokeBorder(
                                .white,
                                lineWidth: Stroke.s2
                            )
                        } else if isLastOne {
                            Circle().fill(.vGold.opacity(0.3))
                        }
                    }
                    .frame(width: Size.tapx44, height: Size.tapx44)
                    .contentShape(.circle)
                    .onTapGesture { vm.tapPin(at: index, proxy: proxy) }
                    .simultaneousGesture(
                        DragGesture(
                            minimumDistance: 0,
                            coordinateSpace: .global
                        )
                        .updating($isFingerDown) { _, state, _ in
                            state = true
                        }
                        .onChanged { drag in
                            vm.moveCorner(
                                at: index,
                                drag: drag,
                                proxy: proxy
                            )
                        }
                    )
                    .position(points[index])
            }
        }
        .onChange(of: isFingerDown) { _, isDown in
            if !isDown { vm.endDrag() }
        }
    }
}

private struct AreaLines: View {
    let points: [CGPoint]
    let isClosed: Bool

    var body: some View {
        Canvas { context, _ in
            let line = Path { $0.addLines(points) }

            if isClosed {
                context.fill(line, with: .color(.vMapLine.opacity(0.3)))
            }

            /// shadow
            for spread in [6, 4, 2] as [CGFloat] {
                context.stroke(
                    line,
                    with: .color(.gray.opacity(0.1)),
                    lineWidth: Stroke.s2 + spread
                )
            }
            context.stroke(line, with: .color(.vMapLine), lineWidth: Stroke.s2)

            if isClosed {
                context.stroke(
                    line,
                    with: .color(.vMapLine),
                    style: StrokeStyle(
                        lineWidth: Stroke.s6,
                        dash: [Stroke.s1o5, Stroke.s9]
                    )
                )

            } else if points.count > 2 {
                let closingLine = Path {
                    $0.addLines([points[0], points[points.count - 1]])
                }

                for spread in [6, 4, 2] as [CGFloat] {
                    context.stroke(
                        closingLine,
                        with: .color(.gray.opacity(0.1)),
                        style: StrokeStyle(
                            lineWidth: Stroke.s1o5 + spread,
                            dash: [6, 6]
                        )
                    )
                }
                context.stroke(
                    closingLine,
                    with: .color(.vMapLine),
                    style: StrokeStyle(lineWidth: Stroke.s1o5, dash: [6, 6])
                )
            }
        }
        // if you remove it will not draw the pin
        .allowsHitTesting(false)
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
