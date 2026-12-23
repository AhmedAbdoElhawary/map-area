//
//  TopBar.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

struct TopBar: View {
    let vm: MapViewModel
    @FocusState.Binding var isSearching: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            if vm.drawing.shapes[0].isEmpty {
                SearchBar(vm: vm, isSearching: $isSearching)
            } else {
                GlassButton(icon: .close, title: Strings.closeProject) {
                    vm.closeProject()
                }
                Spacer()
            }

            GlassButton(icon: .mapStyle, title: Strings.mapStyle) {
                vm.isSatellite.toggle()
            }
        }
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
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            UImage(image: icon, size: Size.iconSmallx18)
                .foregroundStyle(.vInk)
                .frame(width: Size.tapx44, height: Size.tapx44)
                .modifier(MapGlass(radius: Radius.buttonMax))
                .contentShape(.circle)
        }
        .buttonStyle(PressStyle())
        .accessibilityLabel(Text(title))
    }
}
