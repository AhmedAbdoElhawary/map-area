import SwiftData
import SwiftUI

@main struct MyApp: App {
    @AppStorage("language") var language: AppLanguage = .system
    @AppStorage("theme") var theme: AppTheme = .system
    @AppStorage("isOnboarded") var isOnboarded = false
    /// not in the home page, a new language builds it again and the drawing goes
    @State private var vm = MapViewModel()

    init() { LargeTitle.setFont() }

    var body: some Scene {
        WindowGroup {
            Group {
                if isOnboarded { HomePage(vm: vm) } else { OnboardingPage() }
            }
            .environment(\.locale, language.locale)
            .environment(\.layoutDirection, language.layoutDirection)
            .modifier(LayoutAlignment())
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

private struct LayoutAlignment: ViewModifier {
    func body(content: Content) -> some View {
        if #available(iOS 26, *) {
            content.multilineTextAlignment(strategy: .layoutBased)
        } else {
            content
        }
    }
}
