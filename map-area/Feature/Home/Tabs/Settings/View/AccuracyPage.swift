//
//  AccuracyPage.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import SwiftUI

struct AccuracyPage: View {
    var body: some View {
        ScrollView {
            VStack(spacing: Gap.s16) {
                AccuracyCard(title: Strings.zoomInBeforeYouTap, text: Strings.closerCornersText) {
                    ZoomPicture()
                }

                AccuracyCard(title: Strings.smallYardsNeedCare, text: Strings.sameSlipText) {
                    SlipPicture()
                }

                AccuracyCard(title: Strings.estimateNotSurvey, text: Strings.measureOnSiteText) {
                    TapePicture()
                }
            }
            .padding(Gap.s16)
        }
        .background(.vGround)
        .settingsPage(Strings.howAccuracyWorks)
    }
}

private struct AccuracyCard<Picture: View>: View {
    let title: LocalizedStringResource
    let text: LocalizedStringResource
    @ViewBuilder let picture: Picture

    var body: some View {
        VStack(alignment: .leading, spacing: Gap.s4) {
            picture
                .frame(width: 280, height: 140)
                .frame(maxWidth: .infinity)
                .background(.vMapBackdrop)
                .clipShape(.rect(cornerRadius: Radius.tilex14))
                /// the points are from the left, arabic flips only the pins
                .environment(\.layoutDirection, .leftToRight)
                .accessibilityHidden(true)
                .padding(.bottom, Gap.s8)

            Text(title)
                .titleSerif()

            Text(text)
                .subhead()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Gap.s16)
        .background(.vSurfaceRaised, in: .rect(cornerRadius: Radius.floatingCardx26))
    }
}

private struct ZoomPicture: View {
    private let corner = CGPoint(x: 112, y: 36)

    var body: some View {
        ZStack {
            AreaLines(
                shapes: [[
                    CGPoint(x: 28, y: 44), corner, CGPoint(x: 120, y: 108),
                    CGPoint(x: 40, y: 116), CGPoint(x: 28, y: 44),
                ]],
                isWrong: false
            )

            Circle()
                .stroke(.vGold, lineWidth: Stroke.s2)
                .frame(width: 26, height: 26)
                .position(corner)

            ZStack {
                AreaLines(
                    shapes: [[
                        CGPoint(x: -60, y: 62), CGPoint(x: 52, y: 48),
                        CGPoint(x: 66, y: 170), CGPoint(x: -60, y: 62),
                    ]],
                    isWrong: false
                )

                CornerPin(color: .vGold)
                    .position(x: 52, y: 48)
            }
            .frame(width: 104, height: 104)
            .background(.vMapBackdrop)
            .clipShape(.circle)
            .overlay { Circle().stroke(.vMapLine, lineWidth: Stroke.s4) }
            .shadow(.float)
            .position(x: 210, y: 70)
        }
    }
}

private struct SlipPicture: View {
    var body: some View {
        ZStack {
            SlippedYard(x: 36, size: 36)

            SlippedYard(x: 134, size: 100)
        }
    }
}

private struct SlippedYard: View {
    let x: CGFloat
    let size: CGFloat

    var body: some View {
        let top = 126 - size
        let slipped = CGPoint(x: x + size + 12, y: top - 6)

        ZStack {
            AreaLines(
                shapes: [[
                    CGPoint(x: x, y: top), CGPoint(x: x + size, y: top),
                    CGPoint(x: x + size, y: 126), CGPoint(x: x, y: 126),
                    CGPoint(x: x, y: top),
                ]],
                isWrong: false
            )

            Path {
                $0.addLines([
                    CGPoint(x: x, y: top), slipped, CGPoint(x: x + size, y: 126),
                ])
            }
            .stroke(.vGold, style: StrokeStyle(lineWidth: Stroke.s2, dash: [5, 4]))

            CornerPin(color: .vGold)
                .position(slipped)
        }
    }
}

private struct TapePicture: View {
    private let start = CGPoint(x: 70, y: 36)
    private let end = CGPoint(x: 216, y: 108)

    var body: some View {
        ZStack {
            AreaLines(
                shapes: [[
                    start, CGPoint(x: 200, y: 28), end,
                    CGPoint(x: 84, y: 116), start,
                ]],
                isWrong: false
            )

            Path { $0.addLines([start, end]) }
                .stroke(.vGold, style: StrokeStyle(lineWidth: Stroke.s2o5, dash: [8, 6]))

            CornerPin(color: .vStakeFill)
                .position(start)

            CornerPin(color: .vStakeFill)
                .position(end)

            UImage(image: .done)
                .foregroundStyle(.vOnPrimary)
                .frame(width: 32, height: 32)
                .background(.vPrimary, in: .circle)
                .position(x: (start.x + end.x) / 2, y: (start.y + end.y) / 2)
        }
    }
}
