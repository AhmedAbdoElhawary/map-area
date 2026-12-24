//
//  Settings.swift
//  map-area
//
//  Created by ahmed elhawary on 21/12/2026.
//
import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            BaseForm {
                MeasurementsSection()
                AppSection()
                AboutSection()
            }
            .navigationTitle(Text(Strings.settings))
            .toolbar {
                ToolbarItem(placement: .largeTitle) {
                    Text(Strings.settings)
                        .titleLarge()
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
        }
    }
}

private struct MeasurementsSection: View {
    @Environment(\.locale) private var locale
    @AppStorage("units") private var units = UnitSystem.automatic
    @AppStorage("isSatellite") private var isSatellite = true

    var body: some View {
        Section {
            NavigationLink {
                UnitsPage()
            } label: {
                LabeledContent {
                    unitsValue
                        .subhead()
                } label: {
                    Text(Strings.units)
                        .callout()
                }
            }

            SettingsPicker(title: Strings.mapStyle, selection: $isSatellite) {
                Text(Strings.satellite).tag(true)

                Text(Strings.standardMap).tag(false)
            }

            NavigationLink {
                AccuracyPage()
            } label: {
                Text(Strings.howAccuracyWorks)
                    .callout()
            }
        } header: {
            Text(Strings.measurements)
                .overline()
        }
    }

    private var unitsValue: Text {
        guard units == .automatic else { return Text(units.title) }

        let titles = [units.small.title, units.large.title].map { title in
            var title = title
            /// or it takes the iphone language, not the app one
            title.locale = locale
            return String(localized: title)
        }
        return Text(
            Strings.automatic(
                titles.formatted(
                    .list(type: .and, width: .narrow).locale(locale)
                )
            )
        )
    }
}

private struct AppSection: View {
    @AppStorage("language") var language: AppLanguage = .system
    @AppStorage("theme") private var theme = AppTheme.system

    var body: some View {
        Section {
            SettingsPicker(title: Strings.language, selection: $language) {
                ForEach(AppLanguage.allCases, id: \.self) { item in
                    Text(item.title)
                }
            }

            SettingsPicker(title: Strings.theme, selection: $theme) {
                ForEach(AppTheme.allCases, id: \.self) { item in
                    Text(item.title)
                }
            }
        } header: {
            Text(Strings.app)
                .overline()
        }
    }
}

private struct AboutSection: View {
    var body: some View {
        Section {
            NavigationLink {
                FeedbackPage()
            } label: {
                Text(Strings.helpAndFeedback)
                    .callout()
            }

            SettingsLink(
                title: Strings.sourceCodeOnGithub,
                url: "https://github.com/AhmedAbdoElhawary/map-area"
            )
        } header: {
            Text(Strings.about)
                .overline()
        } footer: {
            Text(Strings.noAdsNoAccount)
                .footnote()
                .frame(maxWidth: .infinity)
                .padding(.top, Gap.s12)
        }
    }
}

private struct SettingsPicker<Value: Hashable, Options: View>: View {
    let title: LocalizedStringResource
    @Binding var selection: Value
    @ViewBuilder let options: Options

    var body: some View {
        Picker(selection: $selection) {
            options
        } label: {
            Text(title)
                .callout()
        }
        .pickerStyle(.menu)
        .tint(.vInkMuted)
    }
}

private struct SettingsLink: View {
    let title: LocalizedStringResource
    let url: String

    var body: some View {
        Link(destination: URL(string: url)!) {
            HStack {
                Text(title)
                    .callout()

                Spacer()

                UImage(image: .forward, size: Size.iconTinyx12)
                    .foregroundStyle(.vInkMuted)
            }
        }
    }
}
