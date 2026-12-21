import CoreText
import Foundation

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
}
