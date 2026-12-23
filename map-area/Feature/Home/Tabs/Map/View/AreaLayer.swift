//
//  AreaLayer.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//

import MapKit
import SwiftUI

struct AreaLayerMap: View {
    let vm: MapViewModel
    let proxy: MapProxy
    @GestureState private var isFingerDown = false

    var body: some View {
        let points = vm.points
        let crossedPoints = vm.crossedPoints

        ZStack {
            AreaLines(shapes: vm.drawing.points, isWrong: vm.warning != nil)

            ForEach(points.indices.dropLast(), id: \.self) { index in
                LengthTag(meters: vm.length(from: index))
                    .position(
                        x: (points[index].x + points[index + 1].x) / 2,
                        y: (points[index].y + points[index + 1].y) / 2
                    )
                    .allowsHitTesting(false)
            }

            ForEach(vm.closedCutOuts, id: \.self) { index in
                CutOutTag(meters: vm.cutOutArea(at: index))
                    .position(vm.cutOutCenter(at: index))
                    .allowsHitTesting(false)
            }

            ForEach(points.indices, id: \.self) { index in
                let highlighted = index == vm.highlightedIndex

                CornerPin(
                    color: highlighted
                        ? .vGold
                        : crossedPoints.contains(points[index])
                            ? .vDanger : .vStakeFill
                )
                    .padding(5)
                    .overlay {
                        if vm.allowClosingArea, index == 0 {
                            Circle().strokeBorder(
                                .white,
                                lineWidth: Stroke.s2
                            )
                        } else if highlighted {
                            Circle().fill(.vGold.opacity(0.3))
                        }
                    }
                    .frame(width: Size.tapx44, height: Size.tapx44)
                    .contentShape(.circle)
                    .onTapGesture { vm.tapPin(at: index, proxy: proxy) }
                    .simultaneousGesture(
                        DragGesture(
                            minimumDistance: 0,
                            coordinateSpace: .global
                        )
                        .updating($isFingerDown) { _, state, _ in
                            state = true
                        }
                        .onChanged { drag in
                            vm.moveCorner(
                                at: index,
                                drag: drag,
                                proxy: proxy
                            )
                        }
                    )
                    .position(points[index])
            }
        }
        .onChange(of: isFingerDown) { _, isDown in
            if !isDown { vm.endDrag() }
        }
    }
}


private struct LengthTag: View {
    let meters: CLLocationDistance

    var body: some View {
        Text(
            Measurement(value: meters, unit: UnitLength.meters).converted(
                to: .feet
            ),
            format: .measurement(
                width: .abbreviated,
                usage: .asProvided,
                numberFormatStyle: .number.precision(.fractionLength(1))
            )
        )
        .mapTag()
        .textCase(.uppercase)
        .padding(.horizontal, Gap.s6)
        .padding(.vertical, Gap.s4)
        .background(.vTagBg, in: .rect(cornerRadius: Radius.tagx2))
        .shadow(radius: 5)
    }
}

private struct CutOutTag: View {
    let meters: Double

    var body: some View {
        Text(
            Measurement(value: meters, unit: UnitArea.squareMeters),
            format: .measurement(
                width: .abbreviated,
                usage: .asProvided,
                numberFormatStyle: .number.precision(.fractionLength(1))
            )
        )
        .mapTag()
        .padding(.horizontal, Gap.s6)
        .padding(.vertical, Gap.s4)
        .background(.vTagBg, in: .rect(cornerRadius: Radius.tagx2))
        .shadow(radius: 5)
    }
}
