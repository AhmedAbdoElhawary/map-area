//
//  LocationStep.swift
//  map-area
//
//  Created by ahmed elhawary on 30/12/2026.
//

import SwiftUI

struct LocationStep: View {
    let onDone: () -> Void

    var body: some View {
        VStack(spacing: Gap.s12) {
            ScrollView {
                VStack(spacing: Gap.s12) {
                    Image(.locationYard)
                        .resizable()
                        .scaledToFit()
                        .clipShape(.circle)
                        /// the rest is for the texts
                        .containerRelativeFrame(.vertical) { height, _ in
                            min(max(height - 400, 120), 240)
                        }
                        .accessibilityHidden(true)
                        .padding(.bottom, Gap.s28)

                    Text(Strings.startWhereYoureText)
                        .titleLarge()
                        .accessibilityAddTraits(.isHeader)

                    Text(Strings.plotwiseUsesYourText)
                        .bodyText()
                        .padding(.bottom, Gap.s12)

                    LocationRow(icon: .locate, text: Strings.onlyWhileYouText)

                    LocationRow(icon: .search, text: Strings.preferNotToText)
                }
                .multilineTextAlignment(.center)
                .padding(.top, Gap.s44)
            }
            .scrollBounceBehavior(.basedOnSize)

            BaseButton(title: Strings.continue, infiniteWidth: true, action: onDone)

            Text(Strings.youCanChangeText)
                .footnote()
                .multilineTextAlignment(.center)
        }
        .padding(.horizontal, Gap.s20)
        .padding(.vertical, Gap.s8)
    }
}

private struct LocationRow: View {
    let icon: ImageResource
    let text: LocalizedStringResource

    var body: some View {
        HStack(spacing: Gap.s12) {
            UImage(image: icon, size: Size.iconSmallx18)
                .foregroundStyle(.vPrimary)
                .frame(width: Gap.s24)
                .accessibilityHidden(true)

            Text(text)
                .subhead(color: .vInk)
                .multilineTextAlignment(.leading)

            Spacer(minLength: 0)
        }
        .padding(.horizontal, Gap.s16)
        .padding(.vertical, Gap.s12)
        .background(.vSurfaceRaised, in: .rect(cornerRadius: Radius.controlx16))
    }
}
