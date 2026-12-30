import CoreText
import UIKit

enum Fonts {
    static let serif = "Fraunces"

    static let register: Void = {
        for name in ["Fraunces", "Amiri-Regular", "Amiri-Bold"] {
            guard let url = Bundle.main.url(forResource: name, withExtension: "ttf") else {
                assertionFailure("Missing font file \(name).ttf")
                continue
            }
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }()

    /// built by hand because .custom has no medium fraunces, and can't mix fraunces numbers with amiri letters
    static func uiSerif(_ size: CGFloat, isMedium: Bool = false, isArabic: Bool) -> UIFont {
        register
        /// amiri has only regular and bold, so fraunces digits beside it match them
        let axis = isArabic ? (isMedium ? 400 : 700) : (isMedium ? 500 : 600)
        let amiri = UIFontDescriptor(fontAttributes: [.name: isMedium ? "Amiri-Regular" : "Amiri-Bold"])
        let descriptor = UIFontDescriptor(fontAttributes: [
            .family: serif,
            .cascadeList: [amiri],
            UIFontDescriptor.AttributeName(rawValue: kCTFontVariationAttribute as String): [
                0x7767_6874: axis, 0x6F70_737A: size, // wght, opsz
            ],
        ])
        return UIFont(descriptor: descriptor, size: size)
    }
}
