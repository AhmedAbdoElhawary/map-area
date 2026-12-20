import SwiftUI

/// titles and numbers
extension View {
    func displayXl(size: CGFloat = 52, color: Color = .vInk) -> some View { style(size, .semibold, .largeTitle, color, isSerif: true, tracking: -0.025) }
    func displayL(size: CGFloat = 44, color: Color = .vInk) -> some View { style(size, .semibold, .largeTitle, color, isSerif: true, tracking: -0.02) }
    func titleLarge(size: CGFloat = 34, color: Color = .vInk) -> some View { style(size, .semibold, .largeTitle, color, isSerif: true, tracking: -0.02) }
    func displayM(size: CGFloat = 32, color: Color = .vPrimary) -> some View { style(size, .semibold, .title, color, isSerif: true, tracking: -0.01) }
    func displayS(size: CGFloat = 22, color: Color = .vInk) -> some View { style(size, .semibold, .title2, color, isSerif: true) }
    func titleSerif(size: CGFloat = 20, color: Color = .vInk) -> some View { style(size, .semibold, .title3, color, isSerif: true) }
    func price(size: CGFloat = 18, color: Color = .vInk) -> some View { style(size, .medium, .body, color, isSerif: true) }
    func priceStrong(size: CGFloat = 18, color: Color = .vPrimary) -> some View { style(size, .semibold, .body, color, isSerif: true) }
    func rowName(size: CGFloat = 17, color: Color = .vInk) -> some View { style(size, .medium, .body, color, isSerif: true) }
    func rowNameStrong(size: CGFloat = 17, color: Color = .vInk) -> some View { style(size, .semibold, .headline, color, isSerif: true) }
    func nameSerif(size: CGFloat = 16, color: Color = .vInk) -> some View { style(size, .semibold, .callout, color, isSerif: true) }
}

/// everything else in the app
extension View {
    func unit(size: CGFloat = 18, color: Color = .vInk) -> some View { style(size, .medium, .body, color) }
    func headline(size: CGFloat = 17, color: Color = .vInk) -> some View { style(size, .semibold, .headline, color) }
    func bodyText(size: CGFloat = 17, color: Color = .vInkMuted) -> some View { style(size, .regular, .body, color) }
    func callout(size: CGFloat = 16, color: Color = .vInk) -> some View { style(size, .regular, .callout, color) }
    func calloutStrong(size: CGFloat = 16, color: Color = .vInk) -> some View { style(size, .semibold, .callout, color) }
    func button(size: CGFloat = 16, color: Color = .vOnPrimary) -> some View { style(size, .semibold, .callout, color) }
    func value(size: CGFloat = 16, color: Color = .vInk) -> some View { style(size, .bold, .callout, color) }
    func subhead(size: CGFloat = 15, color: Color = .vInkMuted) -> some View { style(size, .regular, .subheadline, color) }
    func subheadStrong(size: CGFloat = 15, color: Color = .vInk) -> some View { style(size, .semibold, .subheadline, color) }
    func buttonCompact(size: CGFloat = 15, color: Color = .vOnPrimary) -> some View { style(size, .semibold, .subheadline, color) }
    func label(size: CGFloat = 14, color: Color = .vInk) -> some View { style(size, .medium, .subheadline, color) }
    func labelStrong(size: CGFloat = 14, color: Color = .vInk) -> some View { style(size, .bold, .subheadline, color) }
    func bodySmall(size: CGFloat = 14, color: Color = .vInk) -> some View { style(size, .regular, .subheadline, color) }
    func footnote(size: CGFloat = 13, color: Color = .vInkMuted) -> some View { style(size, .regular, .footnote, color) }
    func footnoteMedium(size: CGFloat = 13, color: Color = .vInk) -> some View { style(size, .medium, .footnote, color) }
    func footnoteStrong(size: CGFloat = 13, color: Color = .vPrimary) -> some View { style(size, .bold, .footnote, color) }
    func labelSmall(size: CGFloat = 13, color: Color = .vInk) -> some View { style(size, .medium, .footnote, color) }
    func labelSmallStrong(size: CGFloat = 13, color: Color = .vOnPrimary) -> some View { style(size, .bold, .footnote, color) }
    func caption(size: CGFloat = 12, color: Color = .vInkMuted) -> some View { style(size, .regular, .caption, color) }
    func captionStrong(size: CGFloat = 12, color: Color = .vInk) -> some View { style(size, .bold, .caption, color) }
    func caption2(size: CGFloat = 11, color: Color = .vInkMuted) -> some View { style(size, .medium, .caption2, color, arabicExtra: 1) }
    func caption2Strong(size: CGFloat = 11, color: Color = .vPrimary) -> some View { style(size, .bold, .caption2, color, arabicExtra: 1) }
    func overline(size: CGFloat = 11, color: Color = .vInkMuted) -> some View { style(size, .bold, .caption2, color, tracking: 0.14, isUppercase: true, arabicExtra: 1) }
    func mapTag(size: CGFloat = 11, color: Color = .vTagInk) -> some View { style(size, .bold, nil, color, tracking: 0.04, arabicExtra: 1) }
    func overlineSmall(size: CGFloat = 10, color: Color = .vInkMuted) -> some View { style(size, .bold, .caption2, color, tracking: 0.1, isUppercase: true, arabicExtra: 1) }
    func scaleLabel(size: CGFloat = 10, color: Color = .vInk) -> some View { style(size, .bold, nil, color, tracking: 0.06, arabicExtra: 1) }
}

/// the quote pdf
extension View {
    func docOverline(size: CGFloat = 10, color: Color = .vDocInkMuted) -> some View { style(size, .bold, nil, color, tracking: 0.14, isUppercase: true) }
    func docTitle(size: CGFloat = 16, color: Color = .vDocInk) -> some View { style(size, .semibold, nil, color, isSerif: true) }
    func docBusiness(size: CGFloat = 13, color: Color = .vDocInk) -> some View { style(size, .bold, nil, color) }
    func docBody(size: CGFloat = 11, color: Color = .vDocInk) -> some View { style(size, .regular, nil, color) }
    func docTableHead(size: CGFloat = 11, color: Color = .vDocInk) -> some View { style(size, .bold, nil, color) }
    func docTableCell(size: CGFloat = 11, color: Color = .vDocInk) -> some View { style(size, .regular, nil, color) }
    func docTotal(size: CGFloat = 15, color: Color = .vDocInk) -> some View { style(size, .semibold, nil, color, isSerif: true) }
    func docSmall(size: CGFloat = 10, color: Color = .vDocInkMuted) -> some View { style(size, .regular, nil, color) }
    func docFooter(size: CGFloat = 10, color: Color = .vDocInkMuted) -> some View { style(size, .medium, nil, color) }
    func docLogo(size: CGFloat = 9, color: Color = .vDocInkMuted) -> some View { style(size, .semibold, nil, color) }
    func docPlanLabel(size: CGFloat = 8, color: Color = .vDocInk) -> some View { style(size, .bold, nil, color, tracking: 0.04) }
}

private extension View {
    func style(
        _ size: CGFloat, _ weight: Font.Weight, _ relativeTo: Font.TextStyle?, _ color: Color,
        isSerif: Bool = false, tracking: CGFloat = 0, isUppercase: Bool = false, arabicExtra: CGFloat = 0
    ) -> some View {
        modifier(TextStyleModifier(
            size: size, weight: weight, isSerif: isSerif, tracking: tracking, isUppercase: isUppercase,
            arabicExtra: arabicExtra, isFixed: relativeTo == nil,
            percent: ScaledMetric(wrappedValue: 100, relativeTo: relativeTo ?? .body)
        ))
        .foregroundStyle(color)
    }
}

private struct TextStyleModifier: ViewModifier {
    @Environment(\.locale) private var locale
    let size: CGFloat
    let weight: Font.Weight
    let isSerif: Bool
    let tracking: CGFloat
    let isUppercase: Bool
    let arabicExtra: CGFloat
    /// the map marks and the quote pdf never grow
    let isFixed: Bool
    /// from 100 because ScaledMetric rounds, and 1 would lose the steps between
    let percent: ScaledMetric<CGFloat>

    func body(content: Content) -> some View {
        let isArabic = locale.language.languageCode == .arabic
        /// big numbers break the layout if they grow as much as the body text
        let maxScale: CGFloat = size >= 32 ? 1.2 : size >= 20 ? 1.4 : 1.8
        let scale = isFixed ? 1 : min(percent.wrappedValue / 100, maxScale)
        let fontSize = (isArabic ? size + arabicExtra : size) * scale

        content
            .font(isSerif ? serif(fontSize, isArabic: isArabic) : .system(size: fontSize, weight: weight))
            .lineHeight(.multiple(factor: isArabic ? 1.5 : isSerif ? 1.23 : 1.3))
            .tracking(isArabic ? 0 : tracking * fontSize)
            .textCase(isUppercase && !isArabic ? .uppercase : nil)
    }

    /// built by hand because .custom has no medium fraunces, and can't mix fraunces numbers with amiri letters
    private func serif(_ fontSize: CGFloat, isArabic: Bool) -> Font {
        Fonts.register
        let isMedium = weight == .medium
        /// amiri has only regular and bold, so fraunces digits beside it match them
        let axis = isArabic ? (isMedium ? 400 : 700) : (isMedium ? 500 : 600)
        let amiri = UIFontDescriptor(fontAttributes: [.name: isMedium ? "Amiri-Regular" : "Amiri-Bold"])
        let descriptor = UIFontDescriptor(fontAttributes: [
            .family: Fonts.serif,
            .cascadeList: [amiri],
            UIFontDescriptor.AttributeName(rawValue: kCTFontVariationAttribute as String): [
                0x7767_6874: axis, 0x6F70_737A: fontSize, // wght, opsz
            ],
        ])
        return Font(UIFont(descriptor: descriptor, size: fontSize))
    }
}
