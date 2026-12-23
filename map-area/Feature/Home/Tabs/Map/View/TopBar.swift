//
//  TopBar.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

struct TopBar: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let vm: MapViewModel
    @FocusState.Binding var isSearching: Bool

    var body: some View {
        let isEmpty = vm.drawing.shapes[0].isEmpty

        GlassEffectContainer(spacing: 10) {
            /// all three stay here, glass jumps with no animation when if/else swaps it
            ZStack(alignment: .topLeading) {
                GlassButton(
                    icon: .close,
                    title: Strings.closeProject,
                    isShown: !isEmpty
                ) {
                    vm.closeProject()
                }

                SearchBar(vm: vm, isShown: isEmpty, isSearching: $isSearching)
                    .padding(.trailing, isEmpty ? Size.tapx44 + 10 : 0)
                    .frame(maxWidth: .infinity, alignment: .trailing)

                GlassButton(icon: .mapStyle, title: Strings.mapStyle) {
                    vm.isSatellite.toggle()
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
            }
        }
        .animation(
            Motion.resolved(Motion.standard, reduce: reduceMotion),
            value: isEmpty
        )
    }
}

private struct SearchButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Gap.s8) {
                UImage(image: .search, size: Size.iconSmallx18)
                    .foregroundStyle(.vInkMuted)

                Text(Strings.searchAnAddress)
                    .subhead()
                    .lineLimit(1)
            }
            .padding(.horizontal, Gap.s16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(height: Size.tapx44)
            .modifier(MapGlass(radius: Radius.buttonMax))
            .contentShape(.capsule)
        }
        .buttonStyle(PressStyle())
    }
}

private struct GlassButton: View {
    let icon: ImageResource
    let title: LocalizedStringResource
    var isShown = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            UImage(image: icon, size: Size.iconSmallx18)
                .foregroundStyle(.vInk)
                .frame(width: Size.tapx44, height: Size.tapx44)
                .contentShape(.circle)
        }
        .buttonStyle(PressStyle())
        .accessibilityLabel(Text(title))
        .modifier(GlassDrop(isShown: isShown))
    }
}
