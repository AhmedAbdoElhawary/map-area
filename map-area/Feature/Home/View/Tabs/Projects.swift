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
        }
        .padding(.horizontal, Gap.s20)
        .frame(maxWidth: .infinity,maxHeight: .infinity,alignment: .top)
        .background(.vGround)
    }
}
