//
//  ProjectCard.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

struct ProjectCard: View {
    let project: Project
    let action: () -> Void
    @Environment(\.locale) private var locale
    @AppStorage("units") private var units = UnitSystem.automatic

    var body: some View {
        Button(action: action) {
            HStack(spacing: Gap.s12) {
                ProjectPhoto(project: project)

                VStack(alignment: .leading, spacing: Gap.s4) {
                    Text(project.name)
                        .rowNameStrong()

                    HStack(spacing: Gap.s4) {
                        if let address = project.address, !address.isEmpty {
                            Text(address)
                            Text(verbatim: "·")
                        }

                        Group {
                            if Calendar.current.isDateInToday(project.date) {
                                Text(Strings.today)
                            } else {
                                Text(project.date, format: .dateTime.month().day())
                            }
                        }
                        /// a long address gets cut, not the date
                        .layoutPriority(1)
                    }
                    .footnote()
                }
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .leading)

                VStack(alignment: .trailing) {
                    Text(units.areaNumber(project.squareMeters, in: locale))
                        .titleSerif()

                    Text(units.unit(for: project.squareMeters).title)
                        .caption()
                }
                .lineLimit(1)
                .fixedSize()
            }
            .padding(Gap.s12)
            .background(.vSurfaceRaised, in: .rect(cornerRadius: Radius.cardx18))
            .contentShape(.contextMenuPreview, .rect(cornerRadius: Radius.cardx18))
        }
        .buttonStyle(PressStyle())
    }
}

private struct ProjectPhoto: View {
    let project: Project
    @AppStorage("isSatellite") private var isSatellite = true

    var body: some View {
        let data = isSatellite ? project.satellitePhoto : project.standardPhoto

        ZStack {
            if let photo = data.flatMap(UIImage.init) {
                Image(uiImage: photo)
                    .resizable()
            } else {
                Color.vMapBackdrop
            }
        }
        .frame(width: Size.thumbx72, height: Size.thumbx72)
        .clipShape(.rect(cornerRadius: Radius.tilex14))
        .accessibilityHidden(true)
    }
}
