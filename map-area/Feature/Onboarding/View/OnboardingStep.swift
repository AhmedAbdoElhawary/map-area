//
//  OnboardingStep.swift
//  map-area
//
//  Created by ahmed elhawary on 30/12/2026.
//

import SwiftUI

enum OnboardingStep: Int, CaseIterable {
    case measure, corners, price

    var title: LocalizedStringResource {
        switch self {
        case .measure: Strings.measureTheGroundText
        case .corners: Strings.tapEachCornerText
        case .price: Strings.priceItSendText
        }
    }

    var text: LocalizedStringResource {
        switch self {
        case .measure: Strings.outlineAYardText
        case .corners: Strings.putAStakeText
        case .price: Strings.addYourPriceText
        }
    }
}

struct StepPage: View {
    let step: OnboardingStep
    let pictureHeight: CGFloat

    var body: some View {
        VStack(spacing: 0) {
            StepPicture(step: step)
                .frame(height: pictureHeight)
                .clipShape(.rect(cornerRadius: Radius.sheetx34))
                .dynamicTypeSize(.large)
                .accessibilityHidden(true)
                /// the dots and skip are over it
                .padding(.bottom, Size.buttonx52 + Gap.s6)

            ScrollView {
                VStack(alignment: .leading, spacing: Gap.s12) {
                    Text(step.title)
                        .titleLarge()
                        .accessibilityAddTraits(.isHeader)

                    Text(step.text)
                        .bodyText()
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .padding(.horizontal, Gap.s20)
    }
}

/// drawn for 400 height, small phones scale it down
private struct StepPicture: View {
    let step: OnboardingStep

    var body: some View {
        GeometryReader { area in
            let scale = area.size.height / 400

            Group {
                switch step {
                case .measure: MeasurePicture()
                case .corners: CornersPicture()
                case .price: PricePicture()
                }
            }
            .frame(width: area.size.width / scale, height: 400)
            .scaleEffect(scale)
            .frame(width: area.size.width, height: area.size.height)
        }
    }
}
