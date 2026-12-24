//
//  HomePage.swift
//  map-area
//
//  Created by ahmed elhawary on 20/12/2026.
//

import SwiftUI

enum AppTab: Hashable {
    case map
    case projects
    case settings
}

struct HomePage: View {
    @State var selectedTab: AppTab = .map

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab(value: .map) {
                MapView()
            } label: {
                Label {
                    Text(Strings.measure)
                } icon: {
                    Image.map
                }
            }

            Tab(value: .projects) {
                ProjectsView()
            } label: {
                Label {
                    Text(Strings.projects)
                } icon: {
                    Image.projects
                }
            }
            
            Tab(value: .settings) {
                SettingsView()
            } label: {
                Label {
                    Text(Strings.settings)
                } icon: {
                    Image.settings
                }
            }
        }
        .tint(.vPrimary)


    }
}

#Preview {
    HomePage()
}
