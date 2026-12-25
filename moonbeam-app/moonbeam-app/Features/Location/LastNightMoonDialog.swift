//
//  LastNightMoonDialog.swift
//  moonbeam-app
//

import SwiftUI

/// "Last night's moon is still up." (DAY-TRIP.md §4b): a centred dialog over
/// a dark backdrop, once a day, after midnight, while the previous day's
/// moon is still up. Centred rather than a bottom sheet so it covers the
/// card, whose LIVE line is already in place behind it: nothing on the page
/// changes when it closes (Tessa, 2026-12-22).
///
/// No logic: the copy comes from `LastNightMoon`, the actions from
/// `LocationViewModel`.
struct LastNightMoonDialog: View {

    let lastNight: LastNightMoon
    let onSeeCard: () -> Void
    let onNotNow: () -> Void

    // MARK: - Constants

    private static let backdropOpacity = 0.85
    private static let cornerRadius: CGFloat = 24
    private static let horizontalMargin: CGFloat = 24
    private static let paddingTop: CGFloat = 24
    private static let paddingSides: CGFloat = 20
    private static let paddingBottom: CGFloat = 12
    private static let spacing: CGFloat = 14
    private static let shadowRadius: CGFloat = 25
    private static let shadowOpacity = 0.6
    private static let shadowY: CGFloat = 20

    var body: some View {
        ZStack {
            // A tap outside is "Not now". VoiceOver uses the buttons.
            Color.black.opacity(Self.backdropOpacity)
                .ignoresSafeArea()
                .onTapGesture(perform: onNotNow)
                .accessibilityHidden(true)

            VStack(spacing: Self.spacing) {
                LiveBadge()
                Text(LastNightMoon.dialogTitle)
                    .font(Theme.Fonts.display)
                    .foregroundStyle(Theme.Colors.textPrimary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityAddTraits(.isHeader)
                Text(lastNight.dialogBody)
                    .font(Theme.Fonts.body)
                    .foregroundStyle(Theme.Colors.textBody)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                Button(LastNightMoon.seeCardTitle, action: onSeeCard)
                    .buttonStyle(.primary)
                Button(LastNightMoon.notNowTitle, action: onNotNow)
                    .buttonStyle(.textLink)
            }
            .padding(.top, Self.paddingTop)
            .padding(.horizontal, Self.paddingSides)
            .padding(.bottom, Self.paddingBottom)
            .background(Theme.Colors.surfaceRaised, in: RoundedRectangle(cornerRadius: Self.cornerRadius))
            .overlay {
                RoundedRectangle(cornerRadius: Self.cornerRadius)
                    .strokeBorder(Theme.Colors.strokeRaised, lineWidth: Theme.Metrics.hairline)
            }
            .shadow(color: .black.opacity(Self.shadowOpacity), radius: Self.shadowRadius, y: Self.shadowY)
            .padding(.horizontal, Self.horizontalMargin)
            .accessibilityElement(children: .contain)
            .accessibilityAddTraits(.isModal)
        }
    }
}
