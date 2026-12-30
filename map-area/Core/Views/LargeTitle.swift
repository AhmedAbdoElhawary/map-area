//
//  LargeTitle.swift
//  map-area
//
//  Created by ahmed elhawary on 24/12/2026.
//

import SwiftUI

/// not a toolbar item, going back in arabic shows it on the left for a moment
enum LargeTitle {
    static func setFont() {
        let directions: [UITraitEnvironmentLayoutDirection] = [.leftToRight, .rightToLeft]

        for direction in directions {
            let isArabic = direction == .rightToLeft
            let font = UIFontMetrics(forTextStyle: .largeTitle).scaledFont(
                for: Fonts.uiSerif(34, isArabic: isArabic),
                maximumPointSize: 34 * 1.2
            )
            UINavigationBar.appearance(for: UITraitCollection(layoutDirection: direction))
                .largeTitleTextAttributes = [
                    .font: font,
                    .foregroundColor: UIColor.vInk,
                    .kern: isArabic ? 0 : -0.68,
                    /// or the tail of ع is cut
                    .baselineOffset: isArabic ? 6 : 0,
                ]
        }
    }
}
