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
    @Environment(\.openURL) private var openURL

    var body: some View {
        MapReader { proxy in
            Map(position: $vm.position) { UserAnnotation() }
                .mapStyle(.standard(elevation: .realistic))
                .onMapCameraChange(frequency: .continuous) { context in
                    vm.camera = context.camera
                    vm.visibleRect = context.rect
                    vm.updatePoints(proxy: proxy)
                }
                .highPriorityGesture(
                    SpatialTapGesture().onEnded { tap in
                        vm.tapMap(at: tap.location, proxy: proxy)
                    }
                )
                /// not map content, the map redraws its lines late and they lag behind the pin
                .overlay {
                    Group {
                        AreaLayer(vm: vm, proxy: proxy)
                        Magnifier(vm: vm)
                    }
                    /// arabic flips .position, and the pins go far from the lines
                    .environment(\.layoutDirection, .leftToRight)
                }
                .overlay(alignment: .topTrailing) {
                    ToolRail(vm: vm, proxy: proxy)
                        .padding(.top, 142)
                        .padding(.trailing, Gap.s12)
                }
                .overlay(alignment: .topLeading) {
                    MapHint(vm: vm)
                        .padding(.top, 108)
                        .padding(.leading, Gap.s16)
                }
                .alert(
                    Text(Strings.allowLocation),
                    isPresented: $vm.isLocationAlertShown
                ) {
                    Button(Strings.settings) {
                        openURL(URL(string: UIApplication.openSettingsURLString)!)
                    }
                    Button(Strings.notNow, role: .cancel) {}
                } message: {
                    Text(Strings.plotwiseUsesYourText)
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
        let crossedPoints = vm.crossedPoints

        ZStack {
            AreaLines(shapes: vm.drawing.points, isWrong: vm.warning != nil)

            ForEach(points.indices.dropLast(), id: \.self) { index in
                LengthTag(meters: vm.length(from: index))
                    .position(
                        x: (points[index].x + points[index + 1].x) / 2,
                        y: (points[index].y + points[index + 1].y) / 2
                    )
                    .allowsHitTesting(false)
            }

            ForEach(vm.closedCutOuts, id: \.self) { index in
                CutOutTag(meters: vm.cutOutArea(at: index))
                    .position(vm.cutOutCenter(at: index))
                    .allowsHitTesting(false)
            }

            ForEach(points.indices, id: \.self) { index in
                let highlighted = index == vm.highlightedIndex

                CornerPin(
                    color: highlighted
                        ? .vGold
                        : crossedPoints.contains(points[index])
                            ? .vDanger : .vStakeFill
                )
                    .padding(5)
                    .overlay {
                        if vm.allowClosingArea, index == 0 {
                            Circle().strokeBorder(
                                .white,
                                lineWidth: Stroke.s2
                            )
                        } else if highlighted {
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
    /// first one is the area, the rest are cut-outs
    let shapes: [[CGPoint]]
    let isWrong: Bool

    var body: some View {
        let color: Color = isWrong ? .vDanger : .vMapLine

        Canvas { context, _ in
            if isClosed(shapes[0]) {
                let area = Path { path in
                    shapes.filter(isClosed).forEach { path.addLines($0) }
                }
                /// eoFill leaves the cut-outs empty
                context.fill(
                    area,
                    with: .color(color.opacity(0.3)),
                    style: FillStyle(eoFill: true)
                )
            }

            for (index, points) in shapes.enumerated() {
                let line = Path { $0.addLines(points) }

                if index > 0, isClosed(points) {
                    context.fill(line, with: .color(.vWater))
                    context.stroke(
                        line,
                        with: .color(color),
                        style: StrokeStyle(lineWidth: Stroke.s2, dash: [5, 4])
                    )
                    continue
                }

                /// shadow
                for spread in [6, 4, 2] as [CGFloat] {
                    context.stroke(
                        line,
                        with: .color(.gray.opacity(0.1)),
                        lineWidth: Stroke.s2 + spread
                    )
                }
                context.stroke(line, with: .color(color), lineWidth: Stroke.s2)

                if isClosed(points) {
                    context.stroke(
                        line,
                        with: .color(color),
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
        }
        // if you remove it will not draw the pin
        .allowsHitTesting(false)
    }

    private func isClosed(_ points: [CGPoint]) -> Bool {
        points.count > 2 && points.first == points.last
    }
}

private struct CornerPin: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var isShown = false
    let color: Color

    var body: some View {
        Image.stake
            .symbolRenderingMode(.palette)
            .foregroundStyle(.vStakeRing, color)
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

private struct CutOutTag: View {
    let meters: Double

    var body: some View {
        Text(
            Measurement(value: meters, unit: UnitArea.squareMeters),
            format: .measurement(
                width: .abbreviated,
                usage: .asProvided,
                numberFormatStyle: .number.precision(.fractionLength(1))
            )
        )
        .mapTag()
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

private struct Magnifier: View {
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

private struct ToolRail: View {
    let vm: MapViewModel
    let proxy: MapProxy

    var body: some View {
        let isCutting = vm.drawing.isCutting

        VStack(spacing: 2) {
            RailButton(icon: .corner, title: Strings.corners, isOn: !isCutting) {
                vm.cancelCut()
                vm.centerShape()
            }

            RailButton(icon: .cutout, title: Strings.cutOuts, isOn: isCutting) {
                isCutting ? vm.cancelCut() : vm.startCut()
                vm.centerShape()
            }
            .disabled(!vm.canCut)

            RailButton(icon: .undo, title: Strings.undo) {
                vm.undo(proxy: proxy)
                vm.centerShape()
            }
            .disabled(!vm.canUndo)
            
            RailButton(icon: .locate, title: Strings.useMyLocation) {
                Task { await vm.tapLocate() }
            }
        }
        .padding(.vertical, Gap.s4)
        .frame(width: Size.buttonx52)
        .modifier(MapGlass(radius: Radius.floatingCardx26))
    }
}

private struct RailButton: View {
    @Environment(\.isEnabled) private var isEnabled
    let icon: ImageResource
    let title: LocalizedStringResource
    var isOn: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            UImage(image: icon, size: Size.iconx20)
                .foregroundStyle(isOn ? .vOnPrimary : .vInk)
                .frame(width: Size.tapx44, height: Size.tapx44)
                .background(isOn ? .vPrimary : .clear, in: .circle)
                .contentShape(.circle)
        }
        .buttonStyle(PressStyle())
        .opacity(isEnabled ? 1 : Opacity.disabledx0o4)
        .accessibilityLabel(Text(title))
        .accessibilityAddTraits(isOn ? .isSelected : [])
    }
}

private struct MapHint: View {
    let vm: MapViewModel

    var body: some View {
        Group {
            if let error = vm.message ?? vm.warning {
                Text(error)
                    .footnoteMedium(color: .vSurface)
                    .hintPadding()
                    .background(.vDanger, in: .rect(cornerRadius: Radius.controlx16))
            } else if let area = vm.area {
                Text(
                    Measurement(value: area, unit: UnitArea.squareMeters)
                        .converted(to: .squareFeet),
                    format: .measurement(
                        width: .abbreviated,
                        usage: .asProvided,
                        numberFormatStyle: .number.precision(.fractionLength(0))
                    )
                )
                .footnoteMedium()
                .hintPadding()
                .modifier(MapGlass(radius: Radius.controlx16))
            }
        }
        .frame(maxWidth: 270, alignment: .leading)
        .allowsHitTesting(false)
        .task(id: vm.message) {
            try? await Task.sleep(for: .seconds(2.2))
            if !Task.isCancelled { vm.message = nil }
        }
    }
}

extension View {
    fileprivate func hintPadding() -> some View {
        padding(.horizontal, Gap.s12).padding(.vertical, Gap.s8)
    }
}

private struct MapGlass: ViewModifier {
    @Environment(\.accessibilityReduceTransparency) private var isSolid
    let radius: CGFloat

    func body(content: Content) -> some View {
        content
            .background(
                isSolid ? .vSurface : .vGlassThin,
                in: .rect(cornerRadius: radius)
            )
            .background(.ultraThinMaterial, in: .rect(cornerRadius: radius))
            .overlay {
                RoundedRectangle(cornerRadius: radius)
                    .strokeBorder(.vGlassStroke, lineWidth: Stroke.s1)
            }
            .shadow(.float)
    }
}
