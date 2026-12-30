//
//  MapBottomSheet.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import MapKit
import SwiftData
import SwiftUI

struct MapSheet: ViewModifier {
    let vm: MapViewModel
    let proxy: MapProxy
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var sheetHeight: CGFloat = 270
    @State private var lowHeight: CGFloat = 130
    @State private var mediumHeight: CGFloat = 270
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
                BottomSheet(
                    vm: vm,
                    proxy: proxy,
                    sheetHeight: $sheetHeight,
                    lowHeight: $lowHeight,
                    mediumHeight: $mediumHeight
                )
            }
            .background {
                /// a sheet can miss a new height while it opens, so it needs the right one before
                if !isShown {
                    SheetContent(
                        vm: vm,
                        proxy: proxy,
                        lowHeight: $lowHeight,
                        mediumHeight: $mediumHeight
                    )
                    .hidden()
                }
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
                /// an opened project has no points yet
                let isOpened = isShown && vm.points.isEmpty
                /// the first pin can be under the sheet when it opens
                let isHidden = vm.points.first.map { $0.y > mapHeight - sheetHeight - 70 }
                if isOpened || isHidden == true {
                    /// after the padding, or the map jumps and doesn't fly
                    Task { vm.centerShape() }
                }
            }
    }
}

private struct BottomSheet: View {
    @Bindable var vm: MapViewModel
    let proxy: MapProxy
    @Binding var sheetHeight: CGFloat
    @Binding var lowHeight: CGFloat
    @Binding var mediumHeight: CGFloat
    @State private var isMedium = true
    @State private var height: CGFloat = 0

    var body: some View {
        /// 0 is low and 1 is medium
        let progress = (height - lowHeight) / (mediumHeight - lowHeight)

        SheetContent(
            vm: vm,
            proxy: proxy,
            progress: progress,
            lowHeight: $lowHeight,
            mediumHeight: $mediumHeight
        )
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
        .modifier(SaveAlerts(vm: vm))
        .sheet(item: $vm.exportedProject) { ExportPage(project: $0) }
    }
}

private struct SheetContent: View {
    let vm: MapViewModel
    let proxy: MapProxy
    var progress: CGFloat = 1
    @Binding var lowHeight: CGFloat
    @Binding var mediumHeight: CGFloat
    @AppStorage("units") private var units = UnitSystem.automatic

    var body: some View {
        VStack(alignment: .leading, spacing: Gap.s12) {
            Readout(vm: vm, units: units)

            ZStack(alignment: .topLeading) {
                Summary(vm: vm, units: units)
                    .onGeometryChange(for: CGFloat.self) {
                        $0.frame(in: .named("sheet")).maxY
                    } action: {
                        lowHeight = $0 + Gap.s8
                    }
                    .opacity(1 - progress * 3)

                Details(vm: vm, proxy: proxy, units: units)
                    .opacity(progress * 1.7 - 0.45)
            }
            /// 1 ft equals 0.3 m for swift, so the texts don't change without it
            .id(units)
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
    }
}

private struct Readout: View {
    let vm: MapViewModel
    let units: UnitSystem
    /// nil until the user picks one, then the area size doesn't change it
    @State private var pickedLarge: Bool?

    var body: some View {
        let area = vm.area ?? 0
        let isLarge = pickedLarge ?? (area >= units.large.squareMeters)
        let unit = isLarge ? units.large(for: area) : units.small
        let isOpen = !vm.isAreaClosed && !vm.drawing.isCutting
        let value = isOpen
            ? units.length(vm.perimeter).value
            : vm.area.map { $0 / unit.squareMeters }
        let digits = isLarge && !isOpen ? 2 : (value ?? 0) < 100 ? 1 : 0

        VStack(alignment: .leading, spacing: 0) {
            Group {
                if let project = vm.project {
                    Text(project.name)
                } else {
                    Text(Strings.newProject)
                }
            }
            .overline()
            .lineLimit(1)

            HStack(alignment: .bottom) {
                Group {
                    if let value {
                        Text(value, format: .number.precision(.fractionLength(digits)))
                            .contentTransition(.numericText())
                    } else {
                        Text(verbatim: "—")
                    }
                }
                .displayL()
                .lineLimit(1)
                .minimumScaleFactor(0.5)

                Text(isOpen ? units.lengthTitle : unit.title)
                    .unit()
                    .padding(.bottom, Gap.s8)

                Spacer()

                if vm.area != nil {
                    Picker("", selection: Binding { isLarge } set: { pickedLarge = $0 }) {
                        Text(units.small.title).tag(false)

                        Text(units.large(for: area).title).tag(true)
                    }
                    .pickerStyle(.segmented)
                    .controlSize(.large)
                    .frame(width: 140)
                    .padding(.bottom, Gap.s4)
                }
            }
        }
    }
}

private struct Summary: View {
    let vm: MapViewModel
    let units: UnitSystem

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
                    Text(units.length(vm.perimeter), digits: 0)
                }
            }
        }
        .footnote()
    }
}

private struct Details: View {
    let vm: MapViewModel
    let proxy: MapProxy
    let units: UnitSystem
    @Environment(\.modelContext) private var context

    var body: some View {
        let isDone = vm.isAreaClosed && !vm.drawing.isCutting
        let isAllowed = isDone ? vm.area != nil : vm.allowClosingArea

        VStack(spacing: Gap.s12) {
            HStack(spacing: Gap.s8) {
                Card(
                    title: Strings.perimeter,
                    value: Text(units.length(vm.perimeter), digits: 0)
                )
                Card(
                    title: Strings.cutOuts,
                    value: Text(units.area(0 - vm.cutOutsArea), digits: 0)
                )
                Card(
                    title: Strings.sides,
                    value: Text(vm.drawing.shapes[0].count - 1, format: .number)
                )
            }

            Group {
                if isDone {
                    HStack(spacing: Gap.s8) {
                        BaseButton(
                            title: vm.isSaved ? Strings.saved : Strings.save,
                            isSecondary: true
                        ) {
                            vm.tapSave(in: context)
                        }
                        .disabled(vm.isSaved)

                        BaseButton(
                            icon: Image.quote,
                            title: Strings.exportPdf,
                            infiniteWidth: true
                        ) {
                            vm.tapExport(in: context)
                        }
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
    @Environment(\.layoutDirection) private var layoutDirection

    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .caption()

            /// or the minus flips the number and the unit in arabic
            (Text(verbatim: layoutDirection == .rightToLeft ? "\u{200F}" : "") + value)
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
