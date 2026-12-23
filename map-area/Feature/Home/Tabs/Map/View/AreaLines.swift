//
//  AreaLines.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//
import MapKit
import SwiftUI


struct AreaLines: View {
    /// first one is the area, the rest are cut-outs
    let shapes: [[CGPoint]]
    let isWrong: Bool

    var body: some View {
        let color: Color = isWrong ? .vDanger : .vMapLine

        Canvas { context, _ in
            if isClosed(shapes[0]) {
                let area = Path { path in
                    shapes.filter(isClosed).forEach { path.addLines($0) }
                }
                /// eoFill leaves the cut-outs empty
                context.fill(
                    area,
                    with: .color(color.opacity(0.3)),
                    style: FillStyle(eoFill: true)
                )
            }

            for (index, points) in shapes.enumerated() {
                let line = Path { $0.addLines(points) }

                if index > 0, isClosed(points) {
                    context.fill(line, with: .color(.vWater))
                    context.stroke(
                        line,
                        with: .color(color),
                        style: StrokeStyle(lineWidth: Stroke.s2, dash: [5, 4])
                    )
                    continue
                }

                /// shadow
                for spread in [6, 4, 2] as [CGFloat] {
                    context.stroke(
                        line,
                        with: .color(.gray.opacity(0.1)),
                        lineWidth: Stroke.s2 + spread
                    )
                }
                context.stroke(line, with: .color(color), lineWidth: Stroke.s2)

                if isClosed(points) {
                    context.stroke(
                        line,
                        with: .color(color),
                        style: StrokeStyle(
                            lineWidth: Stroke.s6,
                            dash: [Stroke.s1o5, Stroke.s9]
                        )
                    )

                } else if points.count > 2 {
                    let closingLine = Path {
                        $0.addLines([points[0], points[points.count - 1]])
                    }

                    for spread in [6, 4, 2] as [CGFloat] {
                        context.stroke(
                            closingLine,
                            with: .color(.gray.opacity(0.1)),
                            style: StrokeStyle(
                                lineWidth: Stroke.s1o5 + spread,
                                dash: [6, 6]
                            )
                        )
                    }
                    context.stroke(
                        closingLine,
                        with: .color(.vMapLine),
                        style: StrokeStyle(lineWidth: Stroke.s1o5, dash: [6, 6])
                    )
                }
            }
        }
        // if you remove it will not draw the pin
        .allowsHitTesting(false)
    }

    private func isClosed(_ points: [CGPoint]) -> Bool {
        points.count > 2 && points.first == points.last
    }
}
