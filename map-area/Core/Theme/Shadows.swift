import SwiftUI

struct Shadow {
    let color: Color
    let y: CGFloat
    let blur: CGFloat

    static let float = Shadow(color: .vShadowFloat, y: 8, blur: 28)
    static let control = Shadow(color: .vShadowControl, y: 1, blur: 4)
    static let stake = Shadow(color: .vShadowStake, y: 1, blur: 2)
}

extension View {
    func shadow(_ shadow: Shadow) -> some View {
        self.shadow(color: shadow.color, radius: shadow.blur / 2, y: shadow.y)
    }
}
