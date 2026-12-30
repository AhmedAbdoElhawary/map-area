//
//  ExportPage.swift
//  map-area
//
//  Created by ahmed elhawary on 25/12/2026.
//

import SwiftUI

struct ExportPage: View {
    let project: Project
    @Environment(\.dismiss) private var dismiss
    @Environment(\.locale) private var locale
    @Environment(\.layoutDirection) private var layoutDirection
    @AppStorage("isSatellite") private var isSatellite = true
    @State private var map: ExportMap?
    @State private var isLoading = true

    var body: some View {
        let page = PdfPage(project: project, map: map ?? project.drawnMap())

        NavigationStack {
            BaseForm {
                PagePreview(page: page)
                    .overlay {
                        if isLoading { ProgressView() }
                    }
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)

                PriceSection(project: project)
                DetailsSection(project: project)
                SenderSection()
            }
            .scrollDismissesKeyboard(.interactively)
            .navigationTitle(Text(Strings.exportPdf))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(Strings.cancel, systemImage: Images.syClose) { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    ShareLink(
                        item: PdfFile { try file(of: page) },
                        preview: SharePreview(project.name)
                    ) {
                        Label {
                            Text(Strings.sharePdf)
                        } icon: {
                            Image(systemName: Images.syShare)
                        }
                    }
                    .disabled(isLoading)
                }
            }
        }
        .task {
            map = await project.photoMap(isSatellite: isSatellite)
            isLoading = false
        }
    }

    private func file(of page: PdfPage) throws -> URL {
        let name = project.name.replacing("/", with: "-")
        let url = URL.temporaryDirectory.appending(path: "\(name).pdf")
        var box = CGRect(origin: .zero, size: PdfPage.size)
        guard let pdf = CGContext(url as CFURL, mediaBox: &box, nil) else {
            throw CocoaError(.fileWriteUnknown)
        }

        let renderer = ImageRenderer(
            content: page
                .environment(\.locale, locale)
                .environment(\.layoutDirection, layoutDirection)
        )
        renderer.render { _, draw in
            pdf.beginPDFPage(nil)
            draw(pdf)
            pdf.endPDFPage()
            pdf.closePDF()
        }
        return url
    }
}

private struct PagePreview: View {
    let page: PdfPage
    @State private var width: CGFloat = 0

    var body: some View {
        let scale = width / PdfPage.size.width

        Color.clear
            .aspectRatio(PdfPage.size, contentMode: .fit)
            .onGeometryChange(for: CGFloat.self) { $0.size.width } action: {
                width = $0
            }
            .overlay {
                page
                    .scaleEffect(scale)
                    .frame(width: width, height: PdfPage.size.height * scale)
            }
            .clipShape(.rect(cornerRadius: Radius.thumbx8))
    }
}

private struct PriceSection: View {
    @Bindable var project: Project
    @Environment(\.locale) private var locale
    @AppStorage("units") private var units = UnitSystem.automatic
    @AppStorage("currency") private var currency = Locale.current.currency?.identifier ?? "USD"
    @State private var text = ""

    var body: some View {
        Section {
            TextField(text: $text) {
                Text(Strings.optional)
            }
            .callout()
            .keyboardType(.decimalPad)
            .onAppear {
                text = project.price?.formatted(.number.grouping(.never).locale(.current)) ?? ""
            }
            .onChange(of: text) {
                project.price = try? Double(text, format: .number.locale(.current))
            }

            Picker(selection: $project.priceUnit) {
                Text(Strings.wholeArea).tag(AreaUnit?.none)

                ForEach(priceUnits, id: \.self) { unit in
                    Text(unit.title).tag(AreaUnit?.some(unit))
                }
            } label: {
                Text(Strings.priceIsFor)
                    .callout()
            }
            .tint(.vInkMuted)

            Picker(selection: $currency) {
                ForEach(Locale.commonISOCurrencyCodes, id: \.self) { code in
                    Text(verbatim: "\(code) · \(locale.localizedString(forCurrencyCode: code) ?? "")")
                }
            } label: {
                Text(Strings.currency)
                    .callout()
            }
            .pickerStyle(.navigationLink)
        } header: {
            Text(Strings.price)
                .overline()
        }
    }

    /// the units setting can change after the price was set
    private var priceUnits: [AreaUnit] {
        guard let unit = project.priceUnit, !units.priceUnits.contains(unit)
        else { return units.priceUnits }
        return units.priceUnits + [unit]
    }
}

private struct DetailsSection: View {
    @Bindable var project: Project

    var body: some View {
        Section {
            TextField(text: $project.clientName) {
                Text(Strings.optional)
            }
            .callout()
        } header: {
            Text(Strings.preparedFor)
                .overline()
        }

        Section {
            TextField(text: $project.note, axis: .vertical) {
                Text(Strings.optional)
            }
            .callout()
            .lineLimit(2...6)
        } header: {
            Text(Strings.note)
                .overline()
        }
    }
}

private struct SenderSection: View {
    @AppStorage("senderName") private var name = ""
    @AppStorage("senderPhone") private var phone = ""

    var body: some View {
        Section {
            TextField(text: $name) {
                Text(Strings.yourName)
            }
            .callout()
            .textContentType(.name)

            TextField(text: $phone) {
                Text(Strings.yourPhoneNumber)
            }
            .callout()
            .keyboardType(.phonePad)
            .textContentType(.telephoneNumber)
        } header: {
            Text(Strings.yourDetails)
                .overline()
        } footer: {
            Text(Strings.savedForNextText)
                .footnote()
        }
    }
}
