import SwiftUI

enum AppLanguage: String, CaseIterable {
    case system
    case english = "en"
    case arabic = "ar"

    var locale: Locale {
        self == .system ? .current : Locale(identifier: rawValue)
    }

    var layoutDirection: LayoutDirection {
        locale.language.characterDirection == .rightToLeft ? .rightToLeft : .leftToRight
    }

    var title: LocalizedStringResource {
        switch self {
        case .system: Strings.iphoneLanguage
        case .english: Strings.english
        case .arabic: Strings.arabic
        }
    }
}
