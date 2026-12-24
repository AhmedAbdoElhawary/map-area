//
//  ToolActions.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//
import MapKit
import SwiftUI

struct ToolActions: View {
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
            UImage(image: icon, size: Size.iconSmallx18)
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
