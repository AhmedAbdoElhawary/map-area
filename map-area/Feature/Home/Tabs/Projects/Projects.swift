//
//  Projects.swift
//  map-area
//
//  Created by ahmed elhawary on 21/12/2026.
//
import SwiftData
import SwiftUI

struct ProjectsView: View {
    let onAdd: () -> Void
    let onOpen: (Project) -> Void
    @Query(sort: \Project.date, order: .reverse) private var projects: [Project]

    var body: some View {
        NavigationStack {
            Group {
                if projects.isEmpty {
                    EmptyProjects(onAdd: onAdd)
                        .padding(.horizontal, Gap.s20)
                } else {
                    ProjectList(projects: projects, onOpen: onOpen)
                }
            }
            .background(.vGround)
            .largeTitle(Strings.projects)
            /// with .large the search bar makes the title start small
            .toolbarTitleDisplayMode(.inlineLarge)
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    /// our plus icon is not drawn in the toolbar
                    Button(Strings.newProject, systemImage: Images.syAdd, action: onAdd)
                        .tint(.vPrimary)
                }
            }
        }
        /// what was saved without internet gets its photos and address here
        .task {
            for project in projects where !project.hasAllDetails {
                await project.loadDetails()
            }
        }
    }
}

private struct EmptyProjects: View {
    let onAdd: () -> Void

    var body: some View {
        VStack {
            Spacer()

            VStack {
                Image.emptyProjects

                Text(Strings.noProjectsYet)
                    .titleSerif()
                    .padding(.vertical, Gap.s8)

                Text(Strings.measureAYardText)
                    .subhead()
                    .multilineTextAlignment(.center)
                    .padding(.bottom, Gap.s8)

                BaseButton(icon: Image.add, title: Strings.newProject, action: onAdd)
            }
            .padding(.horizontal, Gap.s52)

            Spacer()

            VStack(alignment: .leading) {
                Text(Strings.whatYouCanText)
                    .overline(color: .vInkMuted)
                    .padding(.bottom, Gap.s8)

                HStack(alignment: .top, spacing: Gap.s8) {
                    MeasureCard(image: Image.sod, title: Strings.lawns, text: Strings.forSodOrText)
                    MeasureCard(image: Image.pavers, title: Strings.patios, text: Strings.forPaversOrText)
                    MeasureCard(image: Image.fence, title: Strings.fences, text: Strings.byTheFoot)
                }
                .fixedSize(horizontal: false, vertical: true)
            }

            Spacer()
        }
    }
}

private struct MeasureCard: View {
    let image: UImage
    let title: LocalizedStringResource
    let text: LocalizedStringResource

    var body: some View {
        Button{
            
        }label:{
            VStack(alignment: .leading, spacing: Gap.s6) {
                image
                    .foregroundStyle(.vPrimary)

                Text(title)
                    .labelStrong()

                Text(text)
                    .caption()
            }
            .padding(Gap.s12)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .background(.vSurfaceRaised, in: .rect(cornerRadius: Radius.controlx16))
        }
        .buttonStyle(PressStyle())
    }
}
