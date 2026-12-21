//
//  Projects.swift
//  map-area
//
//  Created by ahmed elhawary on 21/12/2026.
//
import SwiftUI

struct ProjectsView: View {

    var body: some View {
        VStack {
            HStack {
                Text(Strings.projects)
                    .titleSerif(size: 34)

                Spacer()

                Image.add
                    .foregroundStyle(.vOnPrimary)
                    .padding(Gap.s12)
                    .background(.vPrimary, in: .circle)
                    .backgroundStyle(.vPrimary)

            }
            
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
                
                NewProjectsButton()
        
            }
            .padding(.horizontal, Gap.s52)
            
            Spacer()
            
            VStack(alignment: .leading){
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
        .padding(.horizontal, Gap.s20)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(.vGround)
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

private struct NewProjectsButton: View {

    var body: some View {
        Button {
            /// todo: make an action
        } label: {
            HStack {
                Image.add
                    .foregroundStyle(.vOnPrimary)

                Text(Strings.newProject)
                    .calloutStrong(color: .vOnPrimary)
                    
            }
        }
        .padding(.horizontal,Gap.s24)
        .padding(.vertical,Gap.s16)
        .background(.vPrimary, in: .rect(cornerRadius: Radius.buttonMax))
    }
}
