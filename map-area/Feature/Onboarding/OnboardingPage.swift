//
//  OnboardingPage.swift
//  map-area
//
//  Created by ahmed elhawary on 30/12/2026.
//

import SwiftUI

struct OnboardingPage: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @AppStorage("isOnboarded") private var isOnboarded = false
    @State private var isLocationShown = false

    var body: some View {
        ZStack {
            if isLocationShown {
                LocationStep { isOnboarded = true }
                    .transition(transition)
            } else {
                OnboardingSteps {
                    withAnimation(Motion.resolved(Motion.standard, reduce: reduceMotion)) {
                        isLocationShown = true
                    }
                }
                .transition(transition)
            }
        }
        .background(.vGround)
    }

    private var transition: AnyTransition {
        reduceMotion ? .opacity : .push(from: .trailing)
    }
}

private struct OnboardingSteps: View {
    let onEnd: () -> Void
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var step: OnboardingStep? = .measure

    var body: some View {
        VStack(spacing: Gap.s12) {
            GeometryReader { area in
                /// the rest is for the dots and the texts
                let pictureHeight = min(max(area.size.height - 250, 200), 400)

                ScrollView(.horizontal) {
                    LazyHStack(spacing: 0) {
                        ForEach(OnboardingStep.allCases, id: \.self) { step in
                            StepPage(step: step, pictureHeight: pictureHeight)
                                .containerRelativeFrame(.horizontal)
                        }
                    }
                    .scrollTargetLayout()
                }
                .scrollTargetBehavior(.paging)
                .scrollPosition(id: $step)
                .scrollIndicators(.hidden)
                .overlay(alignment: .top) {
                    StepDots(step: step, onSkip: onEnd)
                        .padding(.horizontal, Gap.s20)
                        .padding(.top, pictureHeight)
                }
            }

            BaseButton(title: isLast ? Strings.getStarted : Strings.next, infiniteWidth: true) {
                goNext()
            }
            .padding(.horizontal, Gap.s20)

            Text(Strings.noAccountNeededText)
                .footnote()
                .multilineTextAlignment(.center)
                .padding(.horizontal, Gap.s20)
        }
        .padding(.vertical, Gap.s8)
    }

    private var isLast: Bool { step == OnboardingStep.allCases.last }

    private func goNext() {
        guard !isLast, let step else { return onEnd() }

        withAnimation(Motion.resolved(Motion.pageIndicator, reduce: reduceMotion)) {
            self.step = OnboardingStep(rawValue: step.rawValue + 1)
        }
    }
}

private struct StepDots: View {
    let step: OnboardingStep?
    let onSkip: () -> Void
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        HStack(spacing: Gap.s6) {
            ForEach(OnboardingStep.allCases, id: \.self) { item in
                Capsule()
                    .fill(item == step ? .vPrimary : .vHairline)
                    .frame(width: item == step ? 20 : Size.progressx6, height: Size.progressx6)
            }

            Spacer()

            if step != OnboardingStep.allCases.last {
                Button(action: onSkip) {
                    Text(Strings.skip)
                        .subheadStrong(color: .vInkMuted)
                        .padding(.horizontal, Gap.s4)
                        .frame(maxHeight: .infinity)
                        .contentShape(.rect)
                }
                .buttonStyle(PressStyle())
            }
        }
        .frame(height: Size.buttonx52)
        .animation(Motion.resolved(Motion.pageIndicator, reduce: reduceMotion), value: step)
    }
}
