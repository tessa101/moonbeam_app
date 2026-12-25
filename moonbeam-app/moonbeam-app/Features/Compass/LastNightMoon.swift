//
//  LastNightMoon.swift
//  moonbeam-app
//

import Foundation

/// The previous day's moon, still up after midnight (DAY-TRIP.md §4b): what
/// today's card says about it in place of its footnote, and what the
/// once-a-day dialog says. Today's card itself always shows today's own
/// trip (PRODUCT FR6); this is the only place last night's moon appears on
/// it.
///
/// Built by `UpNowFormatter.lastNight(set:in:)`, so the set time reads like
/// the card's other times, in the place's zone.
///
/// `nonisolated`: an inert value.
nonisolated struct LastNightMoon: Equatable {

    // MARK: - Copy (Tessa, 2026-12-22)

    static let badgeText = "LIVE"
    static let dialogTitle = "Last night's moon is still up."
    static let seeCardTitle = "See last night's card"
    static let notNowTitle = "Not now"

    // MARK: - Values

    /// When it sets: the line and the dialog disappear then.
    let setDate: Date

    /// "Last night's moon still up. Sets at 6:42 AM.": the card's LIVE line.
    let lineText: String

    /// "It sets at 6:42 AM today, in the WNW.": the dialog's body.
    let dialogBody: String

    /// "Live. Last night's moon is still up. It sets at 6:42 AM, in the
    /// west-northwest. Shows last night's card."
    let accessibilityLabel: String
}
