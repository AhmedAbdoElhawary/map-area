//
//  SearchBar.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import MapKit
import SwiftUI

struct SearchBar: View {
    let vm: MapViewModel
    @FocusState.Binding var isSearching: Bool
    @State private var search = PlaceSearch()
    @State private var text = ""

    var body: some View {
        VStack(spacing: Gap.s8) {
            HStack(spacing: Gap.s8) {
                UImage(image: .search, size: Size.iconSmallx18)
                    .foregroundStyle(.vInkMuted)

                TextField(text: $text) {
                    Text(Strings.searchAnAddress)
                }
                .callout()
                .focused($isSearching)
                .autocorrectionDisabled()
                .submitLabel(.search)
                .onSubmit {
                    if let first = search.places.first { open(first) }
                }

                if isSearching || !text.isEmpty {
                    Button {
                        text = ""
                        isSearching = false
                    } label: {
                        UImage(image: .clear, size: Size.iconSmallx18)
                            .foregroundStyle(.vInkMuted)
                            .frame(width: Size.tapx44, height: Size.tapx44)
                            .contentShape(.circle)
                    }
                    .buttonStyle(PressStyle())
                    .accessibilityLabel(Text(Strings.cancel))
                    .padding(.trailing, -Gap.s12)
                }
            }
            .padding(.horizontal, Gap.s16)
            .frame(height: Size.tapx44)
            .modifier(MapGlass(radius: Radius.buttonMax))

            if isSearching, !search.places.isEmpty {
                VStack(spacing: 0) {
                    ForEach(search.places.prefix(5), id: \.self) { place in
                        PlaceRow(place: place) { open(place) }
                    }
                }
                .padding(.vertical, Gap.s4)
                .modifier(MapGlass(radius: Radius.cardx18))
            }
        }
        .onChange(of: text) {
            search.find(text, near: vm.visibleRect)
        }
    }

    private func open(_ place: MKLocalSearchCompletion) {
        text = place.title
        isSearching = false
        Task { await vm.move(to: place) }
    }
}

private struct PlaceRow: View {
    let place: MKLocalSearchCompletion
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Gap.s12) {
                UImage(image: .address, size: Size.iconSmallx18)
                    .foregroundStyle(.vInkMuted)

                VStack(alignment: .leading) {
                    Text(place.title)
                        .callout()

                    if !place.subtitle.isEmpty {
                        Text(place.subtitle)
                            .footnote()
                    }
                }
                .lineLimit(1)
            }
            .padding(.horizontal, Gap.s16)
            .frame(maxWidth: .infinity, minHeight: Size.rowx56, alignment: .leading)
            .contentShape(.rect)
        }
        .buttonStyle(PressStyle())
    }
}
