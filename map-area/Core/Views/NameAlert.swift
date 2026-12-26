//
//  NameAlert.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

struct NameAlert: ViewModifier {
    let title: LocalizedStringResource
    /// saved when the field is empty
    let suggestion: String
    var startText = ""
    @Binding var isShown: Bool
    let onSave: (String) -> Void
    @State private var text = ""

    func body(content: Content) -> some View {
        content
            .alert(Text(title), isPresented: $isShown) {
                TextField(text: $text, prompt: Text(suggestion)) {
                    Text(Strings.name)
                }
                Button(Strings.cancel, role: .cancel) {}
                Button(Strings.save) {
                    let name = text.trimmingCharacters(in: .whitespacesAndNewlines)
                    onSave(name.isEmpty ? suggestion : name)
                }
            }
            .onChange(of: isShown) {
                if isShown { text = startText }
            }
    }
}
