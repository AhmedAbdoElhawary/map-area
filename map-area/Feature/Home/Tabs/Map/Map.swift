//
//  Map.swift
//  map-area
//
//  Created by ahmed elhawary on 21/12/2026.
//

import MapKit
import SwiftData
import SwiftUI

struct MapView: View {
    @Bindable var vm: MapViewModel
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.modelContext) private var context
    @Namespace private var mapScope
    @FocusState private var isSearching: Bool
    @AppStorage("isDrawedPinBefore") private var isDrawedBefore = false
    @AppStorage("isSatellite") private var isSatellite = true

    var body: some View {
        MapReader { proxy in
            Map(position: $vm.position, scope: mapScope) { UserAnnotation() }
                .mapStyle(
                    isSatellite
                        ? .hybrid(elevation: .realistic)
                        : .standard(elevation: .realistic)
                )
                /// their places are under our buttons
                .mapControls {}
                .onMapCameraChange(frequency: .continuous) { context in
                    vm.camera = context.camera
                    vm.visibleRect = context.rect
                    vm.updatePoints(proxy: proxy)
                }
                .highPriorityGesture(
                    SpatialTapGesture().onEnded { tap in
                        /// closes the keyboard only, or it puts a pin by mistake
                        if isSearching {
                            isSearching = false
                        } else {
                            if !isDrawedBefore { isDrawedBefore = true }
                            vm.tapMap(at: tap.location, proxy: proxy)
                        }
                    }
                )
                .modifier(MapSheet(vm: vm, proxy: proxy))
                /// not map content, the map redraws its lines late and they lag behind the pin
                .overlay {
                    Group {
                        AreaLayerMap(vm: vm, proxy: proxy)
                        MapMagnifier(vm: vm)
                    }
                    /// arabic flips .position, and the pins go far from the lines
                    .environment(\.layoutDirection, .leftToRight)
                }
                .overlay(alignment: .top) {
                    TopBar(vm: vm, isSearching: $isSearching).padding(
                        .horizontal,
                        Gap.s16
                    )
                }
                .overlay(alignment: .topTrailing) {
                    MapCompass(scope: mapScope)
                        .padding(.top, 71)
                        .padding(.trailing, Gap.s16)
                }
                .overlay(alignment: .topTrailing) {
                    ToolActions(vm: vm, proxy: proxy)
                        .padding(.top, 142)
                        .padding(.trailing, Gap.s16)
                }
                .overlay(alignment: .topLeading) {
                    MapHint(vm: vm)
                        .padding(.top, 108)
                        .padding(.leading, Gap.s16)
                }
                .overlay(alignment: .bottom) {
                    if !isDrawedBefore {
                        StartDialog(vm: vm, isSearching: isSearching)
                            .padding(.horizontal, Gap.s16)
                            /// for legal label
                            .padding(.bottom, Gap.s32)
                    }

                }
                .modifier(LocationAlert(vm: vm, isInSheet: false))
                /// the map is ready only once, on launch
                .onChange(of: vm.camera == nil) {
                    vm.restoreDraft(in: context)
                }
                .onChange(of: scenePhase) {
                    if scenePhase != .active { vm.keepDraft() }
                }
                .task {
                    await vm.moveToUserLocation()
                }
                .mapScope(mapScope)
        }
    }
}
