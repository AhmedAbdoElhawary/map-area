//#if DEBUG
//import SwiftUI
//
//struct Gallery: View {
//    private let colors: [ColorResource] = [
//        .vGround, .vSurface, .vSurfaceRaised, .vGlass, .vGlassThin, .vGlassStroke, .vFillSubtle,
//        .vFillMuted, .vHairline, .vInk, .vInkMuted, .vInkDisabled, .vPrimary, .vPrimaryPressed,
//        .vOnPrimary, .vGold, .vOnGold, .vDanger, .vWarning, .vFocus, .vScrim, .vMapLine,
//        .vMapBackdrop, .vWater, .vTagBg, .vTagInk, .vStakeFill, .vStakeRing, .vDocPaper, .vDocInk,
//        .vDocInkMuted, .vDocRule, .vDocFill,
//    ]
//    private let icons: [Image] = [
//        .back, .forward, .close, .clear, .done, .add, .remove, .undo, .share, .search, .recent,
//        .warning, .lock, .sidebar, .map, .projects, .settings, .mapStyle, .locate, .location,
//        .address, .corner, .cutout, .sod, .mulch, .pavers, .fence, .quote, .quoteReady,
//    ]
//
//    var body: some View {
//        ScrollView {
//            VStack(alignment: .leading, spacing: Gap.section) {
//                LazyVGrid(columns: [GridItem(.adaptive(minimum: Size.thumb))], spacing: Gap.stack) {
//                    ForEach(colors, id: \.self) { color in
//                        RoundedRectangle(cornerRadius: Radius.tile)
//                            .fill(Color(color))
//                            .stroke(.vHairline, lineWidth: Stroke.hairline)
//                            .frame(height: Size.button)
//                    }
//                }
//                LazyVGrid(columns: [GridItem(.adaptive(minimum: Size.tap))], spacing: Gap.stack) {
//                    ForEach(icons.indices, id: \.self) { index in
//                        icons[index].font(.system(size: Size.icon))
//                    }
//                }
//                .foregroundStyle(.vInk)
//                VStack(alignment: .leading, spacing: Gap.stack) {
//                    ForEach(TextRole.allCases, id: \.self) { role in
//                        Text(.zoneDefaultName(12)).textRole(role).tone(.vInk)
//                    }
//                }
//            }
//            .padding(Padding.screen)
//        }
//        .background(.vGround)
//    }
//}
//
//#Preview("Light") {
//    Gallery()
//}
//
//#Preview("Dark") {
//    Gallery().preferredColorScheme(.dark)
//}
//
//#Preview("Arabic") {
//    Gallery()
//        .environment(\.locale, Locale(identifier: "ar"))
//        .environment(\.layoutDirection, .rightToLeft)
//}
//#endif
