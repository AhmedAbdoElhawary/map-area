//
//  Settings.swift
//  map-area
//
//  Created by ahmed elhawary on 21/12/2026.
//
import SwiftUI

struct SettingsView: View {
    @AppStorage("language") var language: AppLanguage = .system

    var body: some View {
        Form {
            Picker(selection: $language) {
                ForEach(AppLanguage.allCases, id: \.self) { item in
                    Text(item.title)
                }
            } label: {
                Text(Strings.language)
            }
        }
    }
}
