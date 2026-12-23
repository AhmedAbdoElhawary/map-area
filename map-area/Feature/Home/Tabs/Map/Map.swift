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
                        AreaLayerMap(vm: vm, proxy: proxy)
                        MapMagnifier(vm: vm)
                    }
                    /// arabic flips .position, and the pins go far from the lines
                    .environment(\.layoutDirection, .leftToRight)
                }
                .overlay(alignment: .top) {
                    TopBar(isDrawing: !vm.drawing.shapes[0].isEmpty)
                        .padding(.horizontal, Gap.s16)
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
