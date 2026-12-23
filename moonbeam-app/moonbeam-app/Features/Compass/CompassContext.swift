//
//  CompassContext.swift
//  moonbeam-app
//

import Foundation

/// Everything the compass needs from the rest of the screen, pushed in by
/// `LocationViewModel` whenever any of it changes.
///
/// The compass never reads location state itself: `LocationViewModel` stays
/// the only owner of the place, the day and the permission state.
///
/// `nonisolated`: an inert value.
nonisolated struct CompassContext {

    /// The place the screen shows. `nil` in the first-launch empty state.
    var place: Place?

    /// The last place location detection found this session, if any. How a
    /// searched city is matched to "where you are" (COMPASS.md §2).
    var detectedPlace: Place?

    var authState: LocationAuthState

    /// Precise Location is off (`accuracyAuthorization == .reducedAccuracy`).
    var isPreciseLocationOff = false

    /// The moon table for the selected day: where moonrise and moonset
    /// targets come from, so the compass always agrees with the table.
    var moonDay: MoonDay?

    /// The set the card's set column shows: the first after the day's rise,
    /// often the next morning (`MoonTableViewModel.shownSet`). The moonset
    /// target uses it so the lock and the card agree; `nil` falls back to
    /// `moonDay`'s.
    var tripSet: MoonEvent? = nil

    /// The selected day is the place's today. The live "Moon" target only
    /// exists then (COMPASS.md §1).
    var isToday: Bool

    /// The selected day is the place's yesterday: its card runs live while
    /// its own moon is still up after midnight (DAY-TRIP.md §4b).
    var isYesterday = false

    /// Before `LocationViewModel` has pushed anything: nothing to show.
    static let empty = CompassContext(
        place: nil,
        detectedPlace: nil,
        authState: .notDetermined,
        moonDay: nil,
        isToday: true
    )
}
