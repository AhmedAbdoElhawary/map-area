//
//  MapBottomSheet.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import MapKit
import SwiftUI

struct MapSheet: ViewModifier {
    let vm: MapViewModel
    let proxy: MapProxy
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var sheetHeight: CGFloat = 270
    @State private var mapHeight: CGFloat = 0
    @State private var safeBottom: CGFloat = 0

    func body(content: Content) -> some View {
        let isShown = !vm.isEmpty
        let bottom = isShown ? sheetHeight : 0

        content
            /// or the map shrinks and shows white under it when the sheet goes
            .transaction(value: bottom) { $0.animation = nil }
            .safeAreaPadding(.bottom, bottom)
            .toolbarVisibility(isShown ? .hidden : .visible, for: .tabBar)
            .animation(
                Motion.resolved(Motion.standard, reduce: reduceMotion),
                value: isShown
            )
            .sheet(isPresented: .constant(isShown)) {
                BottomSheet(vm: vm, proxy: proxy, sheetHeight: $sheetHeight)
            }
            .onGeometryChange(for: CGFloat.self) {
                $0.size.height + $0.safeAreaInsets.bottom
            } action: {
                mapHeight = $0
            }
            .onGeometryChange(for: CGFloat.self) {
                $0.safeAreaInsets.bottom
            } action: {
                safeBottom = $0
            }
            .onChange(of: safeBottom + bottom) { old, new in
                vm.keepMapStill(insetChange: new - old, proxy: proxy)
            }
            .onChange(of: isShown) {
                /// the first pin can be under the sheet when it opens
                if let pin = vm.points.first, pin.y > mapHeight - sheetHeight - 70 {
                    /// after the padding, or the map jumps and doesn't fly
                    Task { vm.centerShape() }
                }
            }
    }
}

private struct BottomSheet: View {
    let vm: MapViewModel
    let proxy: MapProxy
    @Binding var sheetHeight: CGFloat
    @AppStorage("areaUnit") private var unit = AreaUnit.sqFt
    @State private var isMedium = true
    @State private var lowHeight: CGFloat = 130
    @State private var mediumHeight: CGFloat = 270
    @State private var height: CGFloat = 0

    var body: some View {
        /// 0 is low and 1 is medium
        let progress = (height - lowHeight) / (mediumHeight - lowHeight)

        VStack(alignment: .leading, spacing: Gap.s12) {
            Readout(vm: vm, unit: $unit)

            ZStack(alignment: .topLeading) {
                Summary(vm: vm, unit: unit)
                    .onGeometryChange(for: CGFloat.self) {
                        $0.frame(in: .named("sheet")).maxY
                    } action: {
                        lowHeight = $0 + Gap.s8
                    }
                    .opacity(1 - progress * 3)

                Details(vm: vm, proxy: proxy, unit: unit)
                    .opacity(progress * 1.7 - 0.45)
            }
            /// 1 ft equals 0.3 m for swift, so the texts don't change without it
            .id(unit)
        }
        .padding(.horizontal, Gap.s20)
        .padding(.top, Gap.s28)
        .padding(.bottom, Gap.s8)
        .coordinateSpace(.named("sheet"))
        .onGeometryChange(for: CGFloat.self) { $0.size.height } action: {
            mediumHeight = $0
        }
        /// or the low sheet squeezes it
        .fixedSize(horizontal: false, vertical: true)
        .frame(minHeight: 0, maxHeight: .infinity, alignment: .top)
        .onGeometryChange(for: CGFloat.self) { $0.size.height } action: {
            height = $0
        }
        .presentationDetents(
            [.height(lowHeight), .height(mediumHeight)],
            selection: Binding {
                .height(isMedium ? mediumHeight : lowHeight)
            } set: {
                isMedium = $0 == .height(mediumHeight)
            }
        )
        .onChange(of: isMedium ? mediumHeight : lowHeight, initial: true) {
            sheetHeight = $1
        }
        .presentationDragIndicator(.visible)
        .presentationBackgroundInteraction(.enabled)
        .interactiveDismissDisabled()
        .modifier(LocationAlert(vm: vm, isInSheet: true))
    }
}

private struct Readout: View {
    let vm: MapViewModel
    @Binding var unit: AreaUnit

    var body: some View {
        let area = vm.area.map { unit.area($0).value }
        let isOpen = !vm.isAreaClosed && !vm.drawing.isCutting
        let value = isOpen ? unit.length(vm.perimeter).value : area

        VStack(alignment: .leading, spacing: 0) {
            Text(Strings.newProject)
                .overline()

            HStack(alignment: .bottom) {
                Group {
                    if let value {
                        Text(value, format: .number.precision(.fractionLength(value < 100 ? 1 : 0)))
                            .contentTransition(.numericText())
                    } else {
                        Text(verbatim: "—")
                    }
                }
                .displayL()
                .lineLimit(1)
                .minimumScaleFactor(0.5)

                Text(isOpen ? unit.lengthTitle : unit.areaTitle)
                    .unit()
                    .padding(.bottom, Gap.s8)

                Spacer()

                AreaUnitPicker(unit: $unit)
                    .padding(.bottom, Gap.s4)
            }
        }
    }
}

private struct Summary: View {
    let vm: MapViewModel
    let unit: AreaUnit

    var body: some View {
        Group {
            if let warning = vm.warning {
                Text(warning)
            } else if vm.drawing.isCutting {
                Text(Strings.closeTheCutOutText)
            } else if !vm.isAreaClosed {
                Text(Strings.theAreaAppearsText)
            } else {
                HStack(spacing: Gap.s4) {
                    Text(Strings.perimeter)
                    Text(unit.length(vm.perimeter), digits: 0)
                }
            }
        }
        .footnote()
    }
}

private struct Details: View {
    let vm: MapViewModel
    let proxy: MapProxy
    let unit: AreaUnit

    var body: some View {
        let isDone = vm.isAreaClosed && !vm.drawing.isCutting
        let isAllowed = isDone ? vm.area != nil : vm.allowClosingArea

        VStack(spacing: Gap.s12) {
            HStack(spacing: Gap.s8) {
                Card(
                    title: Strings.perimeter,
                    value: Text(unit.length(vm.perimeter), digits: 0)
                )
                Card(
                    title: Strings.cutOuts,
                    value: Text(unit.area(0 - vm.cutOutsArea), digits: 0)
                )
                Card(
                    title: Strings.sides,
                    value: Text(vm.drawing.shapes[0].count - 1, format: .number)
                )
            }

            Group {
                if isDone {
                    BaseButton(
                        icon: Image.quote,
                        title: Strings.createQuotePdf,
                        infiniteWidth: true
                    ) {

                    }
                } else {
                    BaseButton(
                        icon: Image.done,
                        title: vm.drawing.isCutting ? Strings.closeCutOut : Strings.closeShape,
                        infiniteWidth: true
                    ) {
                        vm.tapPin(at: 0, proxy: proxy)
                    }
                }
            }
            .disabled(!isAllowed)
            .opacity(isAllowed ? 1 : Opacity.disabledx0o4)
        }
    }
}

private struct Card: View {
    let title: LocalizedStringResource
    let value: Text

    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .caption()

            value
                .value()
        }
        .lineLimit(1)
        .minimumScaleFactor(0.7)
        .padding(.horizontal, Gap.s12)
        .padding(.vertical, Gap.s8)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background(.vFillMuted, in: .rect(cornerRadius: Radius.tilex14))
    }
}

private struct AreaUnitPicker: View {
    @Binding var unit: AreaUnit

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
