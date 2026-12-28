//
//  PdfPage.swift
//  map-area
//
//  Created by ahmed elhawary on 25/12/2026.
//

import SwiftUI

struct PdfPage: View {
    /// letter in the us, a4 for the rest
    static let size =
        Locale.current.region == .unitedStates
        ? CGSize(width: 612, height: 792) : CGSize(width: 595, height: 842)

    let project: Project
    let map: ExportMap
    @AppStorage("senderName") private var senderName = ""
    @AppStorage("senderPhone") private var senderPhone = ""

    var body: some View {
        VStack(alignment: .leading, spacing: Gap.s16) {
            if !senderName.isEmpty || !senderPhone.isEmpty {
                HStack(alignment: .firstTextBaseline) {
                    Text(senderName)
                        .docBusiness()

                    Spacer()

                    Text(senderPhone)
                        .docBody()
                }
                .lineLimit(1)

                Rule()
            }

            VStack(alignment: .leading, spacing: Gap.s4) {
                Text(project.name)
                    .docTitle(size: 26)
                    .lineLimit(2)

                HStack(spacing: Gap.s4) {
                    if let address = project.fullAddress ?? project.address, !address.isEmpty {
                        Text(address)
                        Text(verbatim: "·")
                    }
                    Text(project.date, format: .dateTime.day().month().year())
                        .layoutPriority(1)
                }
                .docSmall()
                .lineLimit(1)
            }

            if !project.clientName.isEmpty {
                VStack(alignment: .leading, spacing: Gap.s4) {
                    Text(Strings.preparedFor)
                        .docOverline()

                    Text(project.clientName)
                        .docBusiness()
                        .lineLimit(1)
                }
            }

            PdfMap(project: project, map: map)
            Numbers(project: project)

            if let total = project.total {
                PriceTable(project: project, total: total)
            }

            if !project.note.isEmpty {
                VStack(alignment: .leading, spacing: Gap.s4) {
                    Text(Strings.note)
                        .docOverline()

                    Text(project.note)
                        .docBody()
                        /// more pushes the page out of the paper
                        .lineLimit(6)
                }
            }

            Spacer(minLength: 0)

            Rule()

            VStack(alignment: .leading, spacing: Gap.s4) {
                Text(Strings.measuredFromSatelliteText)
                    .docSmall()

                Text(Strings.madeWithPlotwise)
                    .docFooter()
            }
        }
        .padding(Gap.s40)
        .frame(width: Self.size.width, height: Self.size.height)
        .background(.vDocPaper)
        /// paper has no dark mode
        .environment(\.colorScheme, .light)
    }
}

private struct PdfMap: View {
    let project: Project
    let map: ExportMap

    var body: some View {
        let points = map.shapes[0]

        ZStack {
            if let photo = map.photo {
                Image(uiImage: photo)
                    .resizable()
            } else {
                Color.vMapBackdrop
            }

            AreaLines(shapes: map.shapes, isWrong: false)

            ForEach(Array(project.corners[0].lengths.enumerated()), id: \.offset) { index, length in
                let start = points[index]
                let end = points[index + 1]

                /// short sides have no room for a tag
                if hypot(end.x - start.x, end.y - start.y) > Gap.s40 {
                    LengthTag(meters: length)
                        .position(
                            x: (start.x + end.x) / 2,
                            y: (start.y + end.y) / 2
                        )
                }
            }
        }
        .environment(\.layoutDirection, .leftToRight)
        .frame(width: ExportMap.size.width, height: ExportMap.size.height)
        .clipShape(.rect(cornerRadius: Radius.thumbx8))
    }
}

private struct Numbers: View {
    let project: Project
    @Environment(\.locale) private var locale
    @AppStorage("units") private var units = UnitSystem.automatic

    var body: some View {
        let cutOuts = project.corners.dropFirst().map(\.squareMeters).reduce(0, +)

        HStack(alignment: .top) {
            PdfNumber(title: Strings.area) {
                HStack(spacing: Gap.s4) {
                    Text(units.areaNumber(project.squareMeters, in: locale))
                    Text(units.unit(for: project.squareMeters).title)
                }
            }
            PdfNumber(title: Strings.perimeter) {
                Text(units.length(project.corners[0].lengths.reduce(0, +)), digits: 0)
            }
            if cutOuts > 0 {
                PdfNumber(title: Strings.cutOuts) {
                    Text(units.area(cutOuts), digits: 0)
                }
            }
        }
    }
}

private struct PdfNumber<Value: View>: View {
    let title: LocalizedStringResource
    @ViewBuilder let value: Value

    var body: some View {
        VStack(alignment: .leading, spacing: Gap.s4) {
            Text(title)
                .docSmall()

            value
                .docTotal(size: 18)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct PriceTable: View {
    let project: Project
    let total: Double
    @Environment(\.locale) private var locale
    @AppStorage("currency") private var currency = Locale.current.currency?.identifier ?? "USD"

    var body: some View {
        VStack(spacing: Gap.s12) {
            Rule()

            if let unit = project.priceUnit, let price = project.price {
                let count = unit.count(in: project.squareMeters)

                HStack(spacing: Gap.s4) {
                    Text(count, format: .number.precision(.fractionLength(unit.digits(for: count))))
                    Text(unit.title)
                    Text(verbatim: "×")
                    Text(money(price))
                    Spacer()
                }
                .docTableCell()
            }

            HStack {
                Text(Strings.total)
                    .docTableHead()

                Spacer()

                Text(money(total))
                    .docTotal(size: 20)
            }
        }
    }

    private func money(_ value: Double) -> String {
        let digits = value == value.rounded() ? 0 : 2
        return value.formatted(
            .currency(code: currency).precision(.fractionLength(digits)).locale(locale)
        )
    }
}

private struct Rule: View {
    var body: some View {
        Color.vDocRule.frame(height: Stroke.s1)
    }
}
