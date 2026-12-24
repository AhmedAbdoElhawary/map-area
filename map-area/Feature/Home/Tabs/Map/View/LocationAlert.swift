//
//  LocationAlert.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

struct LocationAlert: ViewModifier {
    let vm: MapViewModel
    /// the open sheet must show it, or ios closes the sheet for the alert
    let isInSheet: Bool
    @Environment(\.openURL) private var openURL

    func body(content: Content) -> some View {
        content.alert(
            Text(Strings.allowLocation),
            isPresented: Binding {
                vm.isLocationAlertShown && vm.isEmpty != isInSheet
            } set: {
                vm.isLocationAlertShown = $0
            }
        ) {
            Button(Strings.settings) {
                openURL(URL(string: UIApplication.openSettingsURLString)!)
            }
            Button(Strings.notNow, role: .cancel) {}
        } message: {
            Text(Strings.plotwiseUsesYourText)
        }
    }
}
