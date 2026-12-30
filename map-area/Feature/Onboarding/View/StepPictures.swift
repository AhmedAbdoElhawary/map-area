//
//  StepPictures.swift
//  map-area
//
//  Created by ahmed elhawary on 30/12/2026.
//

import SwiftUI

struct MeasurePicture: View {
    @Environment(\.locale) private var locale
    @AppStorage("units") private var units = UnitSystem.automatic
    private let squareMeters = 447.8

    var body: some View {
        YardPicture(image: .measuredYard) {
            LengthTag(meters: 25).position(x: 169, y: 67)
            LengthTag(meters: 19.5).position(x: 277, y: 142)
            LengthTag(meters: 14.7).position(x: 254, y: 262)
            LengthTag(meters: 17.7).position(x: 116, y: 281)
            LengthTag(meters: 14).position(x: 42, y: 170)
            CutOutTag(meters: 47.6).position(x: 178, y: 165)

            CornerPin(color: .vStakeFill).position(x: 48, y: 76)
            CornerPin(color: .vGold).position(x: 290, y: 58)
            CornerPin(color: .vStakeFill).position(x: 312, y: 226)
            CornerPin(color: .vStakeFill).position(x: 196, y: 298)
            CornerPin(color: .vStakeFill).position(x: 36, y: 264)
        } card: {
            VStack(alignment: .leading, spacing: 0) {
                Text(Strings.backyardLawn)
                    .overline()

                HStack(alignment: .firstTextBaseline, spacing: Gap.s6) {
                    Text(units.areaNumber(squareMeters, in: locale))
                        .displayM(color: .vInk)

                    Text(units.unit(for: squareMeters).title)
                        .subhead(color: .vInk)
                }
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 0) {
                Text(Strings.perimeter)
                    .footnote()

                Text(units.length(90.9), digits: 0)
                    .displayS(color: .vPrimary)
            }
        }
    }
}

struct CornersPicture: View {
    var body: some View {
        YardPicture(image: .drawnYard) {
            LengthTag(meters: 25).position(x: 167, y: 82)
            LengthTag(meters: 19.5).position(x: 298, y: 155)

            CornerPin(color: .vStakeFill).position(x: 48, y: 92)
            CornerPin(color: .vStakeFill).position(x: 286, y: 72)
            CornerPin(color: .vStakeFill).position(x: 310, y: 238)
            CornerPin(color: .vGold).position(x: 188, y: 306)
        } card: {
            Text(4, format: .number)
                .subheadStrong(color: .vOnGold)
                .frame(width: 32, height: 32)
                .background(.vGold, in: .circle)

            VStack(alignment: .leading, spacing: 0) {
                Text(Strings.cornerPlaced(4))
                    .subheadStrong()

                Text(Strings.tapTheFirstCornerToCloseTheShapeText)
                    .footnote()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

private struct YardPicture<Marks: View, Card: View>: View {
    let image: ImageResource
    @ViewBuilder let marks: Marks
    @ViewBuilder let card: Card

    var body: some View {
        ZStack { marks }
            .frame(width: 350, height: 400)
            /// wider than the frame, for the wide phones
            .background { Image(image) }
            /// the points are from the left, arabic flips only the pins
            .environment(\.layoutDirection, .leftToRight)
            .frame(maxWidth: .infinity)
            .overlay(alignment: .bottom) {
                HStack(spacing: Gap.s12) { card }
                    .padding(.horizontal, Gap.s16)
                    .padding(.vertical, Gap.s12)
                    .modifier(MapGlass(radius: Radius.floatingCardx26))
                    .padding(Gap.s16)
            }
    }
}

struct PricePicture: View {
    var body: some View {
        ZStack {
            SamplePage()
                .rotationEffect(.degrees(-5))
                .position(x: 139, y: 197)

            SamplePrice()
                .position(x: 222, y: 310)

            HStack(spacing: Gap.s8) {
                Image.share
                    .foregroundStyle(.vOnPrimary)

                Text(Strings.sharePdf)
                    .buttonCompact()
            }
            .padding(.horizontal, Gap.s16)
            .frame(height: Size.tapx44)
            .background(.vPrimary, in: .capsule)
            .shadow(.float)
            .position(x: 262, y: 48)
        }
        .frame(width: 350, height: 400)
        .frame(maxWidth: .infinity)
        .background(.vSurface)
    }
}

private struct SamplePage: View {
    var body: some View {
        VStack(alignment: .leading, spacing: Gap.s12) {
            Text(Strings.greenEdgeLandscaping)
                .docSmall()

            Text(Strings.backyardLawn)
                .docTitle()

            Image(.measuredYard)
                .resizable()
                .scaledToFill()
                .frame(width: 178, height: 120)
                .clipShape(.rect(cornerRadius: Radius.thumbx8))

            Color.vDocRule.frame(height: Stroke.s4)
            Color.vDocRule.frame(width: 120, height: Stroke.s4)

            Text(Strings.total)
                .docTableHead()
        }
        .lineLimit(1)
        .padding(Gap.s16)
        .frame(width: 210, height: 290, alignment: .topLeading)
        .background(.vDocPaper, in: .rect(cornerRadius: Radius.thumbx8))
        .shadow(.float)
        /// paper has no dark mode
        .environment(\.colorScheme, .light)
    }
}

private struct SamplePrice: View {
    @Environment(\.locale) private var locale
    @AppStorage("units") private var units = UnitSystem.automatic
    @AppStorage("currency") private var currency = Locale.current.currency?.identifier ?? "USD"

    var body: some View {
        let area = AreaUnit.m2 == units.small ? 448 : 4820

        VStack(alignment: .leading, spacing: Gap.s12) {
            Text(Strings.price)
                .overline()

            HStack(spacing: Gap.s4) {
                Text(Strings.area)
                    .subhead()

                Spacer()

                Text(area, format: .number)
                    .subheadStrong()

                Text(units.small.title)
                    .subhead(color: .vInk)
            }

            HStack {
                Text(Strings.priceIsFor)
                    .subhead()

                Spacer()

                Text(Strings.wholeArea)
                    .subheadStrong()
            }

            HStack {
                Text(Strings.total)
                    .subhead()

                Spacer()

                Text(2784, format: .currency(code: currency).precision(.fractionLength(0)))
                    .priceStrong()
            }
        }
        .lineLimit(1)
        .padding(Gap.s16)
        .frame(width: 220)
        .background(.vSurfaceRaised, in: .rect(cornerRadius: Radius.cardx18))
        .shadow(.float)
    }
}
