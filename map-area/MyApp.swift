import SwiftUI

@main struct MyApp: App {
    @AppStorage("language") var language: AppLanguage = .system
    @AppStorage("theme") var theme: AppTheme = .system

    var body: some Scene {
        WindowGroup {
            HomePage()
                .environment(\.locale, language.locale)
                .environment(\.layoutDirection, language.layoutDirection)
                /// to make sure the ui rebuild when switching
                .id(language)
                .preferredColorScheme(theme.colorScheme)
        }
    }
}
