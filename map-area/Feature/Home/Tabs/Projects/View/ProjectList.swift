//
//  ProjectList.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftData
import SwiftUI

struct ProjectList: View {
    let projects: [Project]
    let onOpen: (Project) -> Void
    @Environment(\.modelContext) private var context
    @Environment(\.locale) private var locale
    @AppStorage("units") private var units = UnitSystem.automatic
    @State private var text = ""
    @State private var selected: Project?
    @State private var exported: Project?
    @State private var isRenameShown = false
    @State private var isDeleteShown = false

    var body: some View {
        let found = projects.filter(isFound)
        let thisWeek = found.filter {
            Calendar.current.isDate($0.date, equalTo: .now, toGranularity: .weekOfYear)
        }
        let earlier = found.filter { !thisWeek.contains($0) }

        ScrollView {
            LazyVStack(alignment: .leading, spacing: Gap.s12) {
                ProjectSection(
                    title: Strings.thisWeek,
                    projects: thisWeek,
                    onOpen: onOpen,
                    onExport: { exported = $0 },
                    onRename: rename,
                    onDelete: delete
                )
                ProjectSection(
                    title: Strings.earlier,
                    projects: earlier,
                    onOpen: onOpen,
                    onExport: { exported = $0 },
                    onRename: rename,
                    onDelete: delete
                )
            }
            .padding(.horizontal, Gap.s20)
            .padding(.vertical, Gap.s16)
        }
        .scrollDismissesKeyboard(.immediately)
        .overlay {
            if found.isEmpty {
                Text(Strings.noProjectsFound)
                    .subhead()
            }
        }
        .searchable(
            text: $text,
            placement: .navigationBarDrawer(displayMode: .always),
            prompt: Text(Strings.searchProjectsOrText)
        )
        .autocorrectionDisabled()
        .sheet(item: $exported) { ExportPage(project: $0) }
        .modifier(
            NameAlert(
                title: Strings.rename,
                suggestion: selected?.name ?? "",
                startText: selected?.name ?? "",
                isShown: $isRenameShown
            ) { name in
                let others = projects.filter { $0 != selected }
                selected?.name = others.freeName(for: name)
            }
        )
        .alert(Text(Strings.deleteThisProject), isPresented: $isDeleteShown) {
            Button(Strings.delete, role: .destructive) {
                if let selected { context.delete(selected) }
            }
            Button(Strings.cancel, role: .cancel) {}
        } message: {
            Text(Strings.cantBeUndoneText)
        }
    }

    private func rename(_ project: Project) {
        selected = project
        isRenameShown = true
    }

    private func delete(_ project: Project) {
        selected = project
        isDeleteShown = true
    }

    private func isFound(_ project: Project) -> Bool {
        let text = text.trimmingCharacters(in: .whitespacesAndNewlines)
        if text.isEmpty { return true }

        let words = [project.name, project.address, project.fullAddress]
        if words.contains(where: { $0?.localizedStandardContains(text) == true }) {
            return true
        }

        /// digits only, so 6060 and 6,060 are the same, and arabic digits too
        let number = digits(text)
        let size = units.areaNumber(project.squareMeters, in: locale)
        return !number.isEmpty && !text.contains(where: \.isLetter)
            && digits(size).hasPrefix(number)
    }

    private func digits(_ text: String) -> String {
        text.compactMap(\.wholeNumberValue).map(String.init).joined()
    }
}

private struct ProjectSection: View {
    let title: LocalizedStringResource
    let projects: [Project]
    let onOpen: (Project) -> Void
    let onExport: (Project) -> Void
    let onRename: (Project) -> Void
    let onDelete: (Project) -> Void

    var body: some View {
        if !projects.isEmpty {
            Text(title)
                .overline()

            ForEach(projects) { project in
                ProjectCard(project: project) { onOpen(project) }
                    .contextMenu {
                        Button(Strings.exportPdf) { onExport(project) }
                        Button(Strings.rename) { onRename(project) }
                        Button(Strings.delete, role: .destructive) {
                            onDelete(project)
                        }
                    }
            }
        }
    }
}
