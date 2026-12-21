//import SwiftUI
//
//extension SensoryFeedback {
//    static let light: SensoryFeedback = .impact(weight: .light)
//    static let medium: SensoryFeedback = .impact(weight: .medium)
//    static let soft: SensoryFeedback = .impact(flexibility: .soft)
//    static let rigid: SensoryFeedback = .impact(flexibility: .rigid)
//}
//
//extension View {
//    func haptic<T: Equatable>(_ feedback: SensoryFeedback, trigger: T) -> some View {
//        modifier(HapticModifier(feedback: feedback, trigger: trigger))
//    }
//}
//
//private struct HapticModifier<T: Equatable>: ViewModifier {
//    @AppStorage("haptics") private var isEnabled = true
//    let feedback: SensoryFeedback
//    let trigger: T
//
//    func body(content: Content) -> some View {
//        content.sensoryFeedback(feedback, trigger: trigger) { _, _ in isEnabled }
//    }
//}
