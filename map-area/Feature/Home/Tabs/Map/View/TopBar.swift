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
    @AppStorage("isSatellite") private var isSatellite = true
    @State private var text = ""
    @State private var cancelWidth: CGFloat = 0

    var body: some View {
        let isEmpty = vm.isEmpty
        let trailingWidth = isSearching ? cancelWidth : Size.tapx44

        GlassEffectContainer(spacing: 10) {
            ZStack(alignment: .topLeading) {
                GlassButton(
                    icon: .close,
                    title: Strings.closeProject,
                    isShown: !isEmpty
                ) {
                    vm.closeProject()
                }

                SearchBar(
                    vm: vm,
                    isShown: isEmpty,
                    isSearching: $isSearching,
                    text: $text
                )
                    .padding(.trailing, isEmpty ? trailingWidth + 10 : 0)
                    .frame(maxWidth: .infinity, alignment: .trailing)

                GlassButton(
                    icon: .mapStyle,
                    title: Strings.mapStyle,
                    isShown: !isSearching
                ) {
                    isSatellite.toggle()
                }
                .frame(maxWidth: .infinity, alignment: .trailing)

                CancelButton(isShown: isSearching, width: $cancelWidth) {
                    text = ""
                    isSearching = false
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
            }
        }
        .animation(
            Motion.resolved(Motion.standard, reduce: reduceMotion),
            value: isEmpty
        )
        .animation(
            Motion.resolved(Motion.standard, reduce: reduceMotion),
            value: isSearching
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

private struct CancelButton: View {
    let isShown: Bool
    @Binding var width: CGFloat
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(Strings.cancel)
                .buttonCompact(color: .vInk)
                .fixedSize()
                .padding(.horizontal, Gap.s16)
                .frame(height: Size.tapx44)
                .contentShape(.capsule)
                .onGeometryChange(for: CGFloat.self) { $0.size.width } action: {
                    width = $0
                }
        }
        .buttonStyle(PressStyle())
        .modifier(GlassDrop(isShown: isShown))
    }
}
