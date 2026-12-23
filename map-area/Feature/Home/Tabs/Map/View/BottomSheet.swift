//
//  MapBottomSheet.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import MapKit
import SwiftUI

private struct BottomSheet: View {
    var body: some View {
        VStack(alignment: .leading) {
            Text(Strings.backyardLawn)
                .overline(color: .vInkMuted)

            HStack(alignment: .bottom) {
                Text("4,820")
                    .displayL()

                Text(Strings.sqFt)
                    .unit()
                    .padding(.bottom, Gap.s4)

                Spacer()

                AreaUnitPicker()
            }

            HStack {
                Card(title: Strings.perimeter, value: "298 ft")
                Card(title: Strings.poolCutOut, value: "-5144 sq ft")
                Card(title: Strings.sides, value: "5")
            }

            Spacer()

            BaseButton(
                icon: Image.add,
                title: Strings.createQuotePdf,
                infiniteWidth: true,
            ) {

            }

        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .topLeading
        )
        .padding(Gap.s20)

        .presentationDetents([.height(202), .medium, .large])
        .presentationBackgroundInteraction(.enabled(upThrough: .medium))
        .interactiveDismissDisabled()
    }
}

private struct Card: View {
    let title: LocalizedStringResource
    let value: LocalizedStringResource

    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .caption()

            Text(value)
                .value()
        }
        .padding(.horizontal, Gap.s12)
        .padding(.vertical, Gap.s8)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background(.vFillMuted, in: .rect(cornerRadius: Radius.tilex14))
    }
}

enum AreaUnit { case sqFt, m2 }

struct AreaUnitPicker: View {
    @State private var unit = AreaUnit.sqFt

    var body: some View {
        Picker("", selection: $unit) {
            Text(Strings.sqFt).tag(AreaUnit.sqFt)

            Text(Strings.squareMeters).tag(AreaUnit.m2)

        }
        .pickerStyle(.segmented)
        .controlSize(.large)
        .frame(width: 140)
    }
}
