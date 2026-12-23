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
    let isShown: Bool
    @FocusState.Binding var isSearching: Bool
    @State private var search = PlaceSearch()
    @State private var text = ""
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        let places = isSearching ? search.places.prefix(5) : []
        let isOpen = !places.isEmpty

        ZStack(alignment: .top) {
            VStack(spacing: 0) {
                ForEach(places.indices, id: \.self) { index in
                    PlaceRow(place: places[index]) { open(places[index]) }
                        /// or the old and new names fade over each other
                        .animation(nil, value: places[index])
                }
            }
            .padding(.vertical, Gap.s4)
            .modifier(GlassDrop(isShown: isOpen, radius: Radius.cardx18))
            .padding(.top, isOpen ? Size.tapx44 + 10 : 0)
            .animation(
                Motion.resolved(Motion.standard, reduce: reduceMotion),
                value: places.count
            )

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
            .modifier(GlassDrop(isShown: isShown))
        }
        .onChange(of: text) {
            search.find(text, near: vm.visibleRect)
        }
        .onChange(of: isShown) { text = "" }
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
            .frame(
                maxWidth: .infinity,
                minHeight: Size.rowx56,
                alignment: .leading
            )
            .contentShape(.rect)
        }
        .buttonStyle(PressStyle())
    }
}
