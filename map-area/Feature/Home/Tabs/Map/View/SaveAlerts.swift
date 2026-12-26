//
//  SaveAlerts.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftData
import SwiftUI

struct SaveAlerts: ViewModifier {
    @Bindable var vm: MapViewModel
    @Environment(\.modelContext) private var context
    @Environment(\.locale) private var locale
    @Query private var projects: [Project]

    func body(content: Content) -> some View {
        content
            .alert(
                Text(Strings.saveThisArea),
                isPresented: $vm.isCloseAlertShown
            ) {
                if vm.warning == nil {
                    Button(Strings.save) {
                        vm.tapSave(thenClose: true, in: context)
                    }
                }
                Button(Strings.dontSave, role: .destructive) {
                    vm.closeProject()
                }
                Button(Strings.cancel, role: .cancel) {}
            } message: {
                Text(vm.warning ?? Strings.findItInProjectsText)
            }
            .modifier(
                NameAlert(
                    title: Strings.nameThisArea,
                    suggestion: projects.suggestedName(in: locale),
                    isShown: $vm.isNameAlertShown
                ) { name in
                    vm.save(as: projects.freeName(for: name), in: context)
                }
            )
    }
}
