//
//  FeedbackPage.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

struct FeedbackPage: View {
    @Environment(\.dismiss) private var dismiss
    @State private var vm = FeedbackViewModel()

    var body: some View {
        BaseForm {
            Section {
                TextField(text: $vm.message, axis: .vertical) {
                    Text(Strings.messagePlaceholder)
                }
                .callout()
                .lineLimit(6...12)
            } header: {
                Text(Strings.message)
                    .overline()
            }

            Section {
                TextField(text: $vm.email) {
                    Text(Strings.emailPlaceholder)
                }
                .callout()
                .keyboardType(.emailAddress)
                .textContentType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            } header: {
                Text(Strings.emailOptional)
                    .overline()
            } footer: {
                Text(Strings.feedbackPrivacyText)
                    .footnote()
            }

            Section {
                BaseButton(title: Strings.send, infiniteWidth: true) {
                    Task { await vm.send() }
                }
                .opacity(vm.canSend ? 1 : Opacity.disabledx0o4)
                .overlay {
                    if vm.isSending { ProgressView() }
                }
                .disabled(!vm.canSend)
                .listRowInsets(EdgeInsets())
                .listRowBackground(Color.clear)
            }
        }
        .scrollDismissesKeyboard(.interactively)
        .settingsPage(Strings.helpAndFeedback)
        .alert(
            Text(vm.isSent ? Strings.thankYou : Strings.couldNotSend),
            isPresented: $vm.isResultShown
        ) {
            Button(Strings.done) {
                if vm.isSent { dismiss() }
            }
        } message: {
            Text(vm.isSent ? Strings.messageSentText : Strings.messageKeptText)
        }
    }
}
