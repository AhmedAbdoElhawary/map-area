//
//  UnitsPage.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

struct UnitsPage: View {
    @AppStorage("units") private var units = UnitSystem.automatic

    var body: some View {
        BaseForm {
            Section {
                ForEach(UnitSystem.allCases, id: \.self) { item in
                    UnitRow(item: item, isOn: item == units) { units = item }
                }
            } header: {
                Text(Strings.sameYardText)
                    .overline()
            } footer: {
                Text(Strings.feddanText)
                    .footnote()
            }
        }
        .settingsPage(Strings.units)
    }
}

private struct UnitRow: View {
    @Environment(\.locale) private var locale
    let item: UnitSystem
    let isOn: Bool
    let action: () -> Void

    private let yard = 448.0

    var body: some View {
        Button(action: action) {
            HStack(spacing: Gap.s12) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(item.title)
                        .callout()

                    detail
                        .footnote()
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                example
                    .footnote()

                UImage(image: .done, size: Size.iconSmallx18)
                    .foregroundStyle(.vPrimary)
                    .opacity(isOn ? 1 : 0)
            }
            .frame(minHeight: Size.tapx44)
            .contentShape(.rect)
        }
        .buttonStyle(PressStyle())
        .accessibilityAddTraits(isOn ? .isSelected : [])
    }

    private var detail: Text {
        switch item {
        case .automatic: Text(Strings.followsYourRegion)
        case .feet: Text("\(Text(Strings.sqFt)) · \(Text(Strings.acre))")
        case .hectares: Text("\(Text(Strings.squareMeters)) · \(Text(Strings.hectare))")
        case .feddan: Text("\(Text(Strings.squareMeters)) · \(Text(Strings.kirat)) · \(Text(Strings.feddan))")
        }
    }

    private var example: Text {
        switch item {
        case .automatic, .hectares:
            return Text(item.area(yard), digits: 0)
        case .feet:
            let acres = yard / AreaUnit.acre.squareMeters
            return Text("\(acres, format: .number.precision(.fractionLength(2))) \(Text(Strings.acre))")
        case .feddan:
            let kirat = yard / AreaUnit.kirat.squareMeters
            let sahm = kirat.truncatingRemainder(dividingBy: 1) * 24
            return Text(
                Strings.kiratAndSahm(
                    kirat: Int(kirat).formatted(.number.locale(locale)),
                    sahm: Int(sahm).formatted(.number.locale(locale))
                )
            )
        }
    }
}
