//
//  CornerPin.swift
//  map-area
//
//  Created by ahmed elhawary on 23/12/2026.
//
import MapKit
import SwiftUI


struct CornerPin: View {
   @Environment(\.accessibilityReduceMotion) private var reduceMotion
   @State private var isShown = false
   let color: Color

   var body: some View {
       Image.stake
           .symbolRenderingMode(.palette)
           .foregroundStyle(.vStakeRing, color)
           .shadow(
               color: .black.opacity(0.5),
               radius: 5
           )

           .scaleEffect(isShown || reduceMotion ? 1 : 0.3)
           .opacity(isShown ? 1 : 0)
           /// not onAppear, the first pin loads slow and skips the animation
           /// map ignores withAnimation on new annotations, so the pin animates itself

           .task {
               withAnimation(
                   Motion.resolved(Motion.lift, reduce: reduceMotion)
               ) {
                   isShown = true
               }
           }
   }
}
