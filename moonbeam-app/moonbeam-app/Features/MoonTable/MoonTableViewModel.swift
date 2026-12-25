//
//  MoonTableViewModel.swift
//  moonbeam-app
//

import Foundation
import Observation

/// Presents one place's `MoonDay` for the moon card (DESIGN-1.1.md §3.2):
/// the phase row and the two rise/set columns, as display strings.
///
/// Built by `LocationViewModel` for the selected day and rebuilt when the
/// place or day changes, so it holds no state of its own beyond the day it
/// was built for. Replaces Step 2's spike table model.
@Observable
final class MoonTableViewModel {

    // MARK: - Types

    /// One rise/set column.
    struct Column: Equatable {

        /// What sits under the column label.
        enum Detail: Equatable {
            /// "9:10 PM" (its day period marked, to be set smaller), the
            /// place's zone abbreviation when it differs from the phone's
            /// ("AEST"), and "58° ENE".
            case time(TimeText, timeZone: String?, direction: String)
            /// No rise (or set) this day (COMPASS-1.1.md §9.10): "After
            /// midnight" and the next one, "Sun 12:20 AM"; or "Not today"
            /// and `nil` when the next is more than a day away.
            case missing(String, next: String?)
        }

        /// "↑ Moonrise".
        let title: String
        let detail: Detail
        let accessibilityLabel: String
    }

    // MARK: - State

    let place: Place

    /// The day this table is for, which is the selected day, not necessarily
    /// today. `LocationViewModel` compares against it to tell whether the day
    /// has rolled over.
    let day: Date

    let moonDay: MoonDay

    let rise: Column
    let set: Column

    /// The moonrise the rise column shows: the day's, or the next one on a
    /// day without (`nil` when that's more than a day away). The map draws
    /// its line (MAP.md §3.4).
    let shownRise: MoonEvent?
    /// The moonset the set column shows: the first after `shownRise`, so
    /// the day owns the trip that rises on it and never starts with a set
    /// (Tessa, 2026-12-12). Often the next morning. The compass's moonset
    /// target and the map use it too.
    let shownSet: MoonEvent?

    /// "Waning Gibbous".
    let phaseName: String
    /// "75% lit"; VoiceOver's label still says "at midnight".
    let illuminationText: String
    /// "75%", when even a shrunk header line has no room for " lit".
    let illuminationPercentText: String
    let phaseAccessibilityLabel: String
    let glyph: PhaseGlyphGeometry

    // MARK: - Init

    /// Computed once on construction. Safe because `moonDay(for:on:)` is
    /// synchronous, pure and well under the 50 ms budget in PRODUCT NFR2.
    ///
    /// - Parameters:
    ///   - deviceTimeZone: the phone's zone, which decides whether times
    ///     carry the place's zone abbreviation (§11 Q3).
    ///   - isToday: the day is the place's today, so a set after midnight
    ///     reads "Sets tomorrow"; on other days it names the weekday.
    init(
        moonService: any MoonService,
        place: Place,
        day: Date,
        deviceTimeZone: TimeZone,
        isToday: Bool = false,
        formatter: MoonTableFormatter = MoonTableFormatter()
    ) {
        let moonDay = moonService.moonDay(for: place, on: day)
        self.place = place
        self.day = day
        self.moonDay = moonDay

        // The next day, unless the day's set already follows its rise: for
        // "After midnight, Sun 12:20 AM" on a day without a rise or set
        // (COMPASS-1.1.md §9.10), and for the trip's set, which often falls
        // the next morning.
        let setsSameDay: Bool = if let dayRise = moonDay.rise, let daySet = moonDay.set {
            daySet.date > dayRise.date
        } else {
            false
        }
        let nextDay: MoonDay? = setsSameDay ? nil : Self.day(after: day, by: 1, in: place.timeZone)
            .map { moonService.moonDay(for: place, on: $0) }
        let rise = moonDay.rise ?? nextDay?.rise
        shownRise = rise
        let tripSet = Self.firstSet(
            after: rise,
            candidates: [moonDay.set, nextDay?.set],
            later: { Self.day(after: day, by: 2, in: place.timeZone).flatMap { moonService.moonDay(for: place, on: $0).set } }
        )
        shownSet = tripSet ?? moonDay.set ?? nextDay?.set
        self.rise = Self.column(
            .rise,
            moonDay.rise,
            next: nextDay?.rise,
            place: place,
            deviceTimeZone: deviceTimeZone,
            formatter: formatter
        )
        if let tripSet {
            let calendar = Self.calendar(in: place.timeZone)
            let laterDay: (title: String, spoken: String)? = if calendar.isDate(tripSet.date, inSameDayAs: day) {
                nil
            } else {
                formatter.laterDaySet(
                    tripSet.date,
                    in: place.timeZone,
                    saysTomorrow: isToday && Self.day(after: day, by: 1, in: place.timeZone)
                        .map { calendar.isDate(tripSet.date, inSameDayAs: $0) } == true
                )
            }
            set = Self.setColumn(
                tripSet,
                laterDay: laterDay,
                place: place,
                deviceTimeZone: deviceTimeZone,
                formatter: formatter
            )
        } else {
            set = Self.column(
                .set,
                moonDay.set,
                next: nextDay?.set,
                place: place,
                deviceTimeZone: deviceTimeZone,
                formatter: formatter
            )
        }

        // A principal phase that falls on this day names it ("Full Moon"),
        // so the header agrees with the footnote's "Full moon" (Tessa,
        // 2026-12-12: the header read "Waning Gibbous · 99% lit"). The
        // percentage stays tonight's midnight's (FR5).
        let shownPhase = moonService.exactPrincipalPhase(on: day, in: place.timeZone) ?? moonDay.phase
        phaseName = formatter.phaseName(for: shownPhase)
        illuminationText = formatter.lit(moonDay.illumination)
        illuminationPercentText = formatter.percentLit(moonDay.illumination)
        phaseAccessibilityLabel = formatter.phaseAccessibilityLabel(
            phase: shownPhase,
            illumination: moonDay.illumination
        )
        glyph = PhaseGlyphGeometry(illumination: moonDay.illumination, phaseAngle: moonDay.phaseAngle)
    }

    // MARK: - Helpers

    private static func calendar(in timeZone: TimeZone) -> Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        return calendar
    }

    /// The start of the day `count` days after `day` in `timeZone`.
    private static func day(after day: Date, by count: Int, in timeZone: TimeZone) -> Date? {
        let calendar = Self.calendar(in: timeZone)
        return calendar.date(byAdding: .day, value: count, to: calendar.startOfDay(for: day))
    }

    /// The first set after `rise`: today's or tomorrow's, else the day
    /// after's (`later`, looked up only when needed). `nil` without a rise.
    private static func firstSet(
        after rise: MoonEvent?,
        candidates: [MoonEvent?],
        later: () -> MoonEvent?
    ) -> MoonEvent? {
        guard let rise else { return nil }
        if let found = candidates.compactMap({ $0 }).first(where: { $0.date > rise.date }) { return found }
        return later().flatMap { $0.date > rise.date ? $0 : nil }
    }

    /// The set column for the trip's set: "↓ Sets tomorrow" (today) or
    /// "↓ Sets Thu" (other days) when it falls after the selected day.
    ///
    /// - Parameter laterDay: the title and spoken day for a set on a later
    ///   day; `nil` for one the same day.
    private static func setColumn(
        _ moonEvent: MoonEvent,
        laterDay: (title: String, spoken: String)?,
        place: Place,
        deviceTimeZone: TimeZone,
        formatter: MoonTableFormatter
    ) -> Column {
        let abbreviation = formatter.timeZoneAbbreviation(for: place, at: moonEvent.date, deviceTimeZone: deviceTimeZone)
        return Column(
            title: laterDay?.title ?? formatter.eventTitle(.set),
            detail: .time(
                formatter.timeText(moonEvent.date, in: place.timeZone),
                timeZone: abbreviation,
                direction: formatter.direction(for: moonEvent.azimuth)
            ),
            accessibilityLabel: formatter.accessibilityLabel(
                for: .set,
                moonEvent,
                place: place,
                timeZoneAbbreviation: abbreviation,
                dayContext: laterDay?.spoken
            )
        )
    }

    /// - Parameter next: the same event on the next day, for a day without
    ///   one; `nil` there means it's more than a day away.
    private static func column(
        _ event: MoonTableFormatter.Event,
        _ moonEvent: MoonEvent?,
        next: MoonEvent?,
        place: Place,
        deviceTimeZone: TimeZone,
        formatter: MoonTableFormatter
    ) -> Column {
        let abbreviation = moonEvent.flatMap {
            formatter.timeZoneAbbreviation(for: place, at: $0.date, deviceTimeZone: deviceTimeZone)
        }
        let title = formatter.eventTitle(event)
        guard let moonEvent else {
            let nextText = next.map { formatter.nextEventText($0.date, in: place.timeZone) }
            return Column(
                title: title,
                detail: .missing(
                    nextText == nil ? MoonTableFormatter.notTodayText : MoonTableFormatter.afterMidnightText,
                    next: nextText?.shown
                ),
                accessibilityLabel: formatter.missingAccessibilityLabel(for: event, nextSpoken: nextText?.spoken)
            )
        }
        return Column(
            title: title,
            detail: .time(
                formatter.timeText(moonEvent.date, in: place.timeZone),
                timeZone: abbreviation,
                direction: formatter.direction(for: moonEvent.azimuth)
            ),
            accessibilityLabel: formatter.accessibilityLabel(
                for: event,
                moonEvent,
                place: place,
                timeZoneAbbreviation: abbreviation
            )
        )
    }
}
