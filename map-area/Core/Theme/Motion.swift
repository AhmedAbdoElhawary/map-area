import SwiftUI

enum Motion {
    static let standard = Animation.spring(response: 0.42, dampingFraction: 0.86)
    static let counter = Animation.spring(response: 0.4, dampingFraction: 0.88)
    static let pageIndicator = Animation.spring(response: 0.4, dampingFraction: 0.86)
    static let listGlide = Animation.spring(response: 0.45, dampingFraction: 0.9)

    static let lift = Animation.spring(response: 0.38, dampingFraction: 0.84)
    static let liftScale: CGFloat = 1.03

    static let shakeOffset: CGFloat = 8
    static let shakeStep = 0.06

    static let toastDismiss: Duration = .seconds(5)

    static let reducedFade = 0.25

    static func resolved(_ animation: Animation, reduce: Bool) -> Animation {
        reduce ? .easeInOut(duration: reducedFade) : animation
    }
}
