//
//  StartDialog.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

struct StartDialog: View {
    let vm: MapViewModel
    let isSearching: Bool

    var body: some View {
        MapDialog(
            image: .emptyProjects,
            title: Strings.wheresTheGround,
            text: Strings.tapTheMapText,
            isShown: vm.drawing.shapes[0].isEmpty && !isSearching
        )
    }
}
