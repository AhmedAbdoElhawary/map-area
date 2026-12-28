import SwiftData
import SwiftUI

@main struct MyApp: App {
    @AppStorage("language") var language: AppLanguage = .system
    @AppStorage("theme") var theme: AppTheme = .system

    var body: some Scene {
        WindowGroup {
            HomePage()
                .environment(\.locale, language.locale)
                .environment(\.layoutDirection, language.layoutDirection)
                .multilineTextAlignment(strategy: .layoutBased)
                .id(language)
                .preferredColorScheme(theme.colorScheme)
                .onChange(of: language, initial: true) {
                    for case let scene as UIWindowScene in UIApplication.shared.connectedScenes {
                        scene.traitOverrides.layoutDirection = .init(language.layoutDirection)
                    }
                }
        }
        .modelContainer(for: Project.self)
    }
}
 
