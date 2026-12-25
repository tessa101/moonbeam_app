//
//  MoonTableTripTests.swift
//  moonbeam-appTests
//

import Foundation
import Testing
@testable import moonbeam_app

/// A day owns the trip that rises on it (Tessa, 2026-12-12): the set column
/// shows the set after the day's rise, never this morning's set from the trip
/// before. A next-morning set is spoken as "tomorrow" only while viewing today;
/// any other day names the weekday, "Sets Wed" (Tessa, 2026-12-22). The
/// header names a principal phase that falls on the day, so it agrees with
/// the footnote.
///
/// Irvine, Nov 24, 2026, as Tessa tested: rise 4:42 PM at 58°, the next set
/// 6:46 AM at 301°. Unlike `FakeMoonService`, this fake gives each day its
/// own events, so "the next morning" exists.
@Suite("Moon table: the day's trip")
@MainActor
struct MoonTableTripTests {

    // MARK: - Fixtures

    private static let zone = TimeZone(identifier: "America/Los_Angeles") ?? .gmt
    private static let formatter = MoonTableFormatter(locale: Locale(identifier: "en_US"))
    private static let irvine = Place(name: "Irvine", region: "CA", latitude: 33.68, longitude: -117.83, timeZone: zone)

    private static func date(_ day: Int, _ hour: Int, _ minute: Int = 0) -> Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = zone
        return calendar.date(from: DateComponents(year: 2026, month: 11, day: day, hour: hour, minute: minute)) ?? .distantPast
    }

    private static func table(on day: Int, isToday: Bool = false, service: TripMoonService = TripMoonService()) -> MoonTableViewModel {
        MoonTableViewModel(
            moonService: service,
            place: irvine,
            day: date(day, 0),
            deviceTimeZone: zone,
            isToday: isToday,
            formatter: formatter
        )
    }

    // MARK: - Set column

    @Test("Viewing today, an evening rise's next-morning set names the weekday, spoken as tomorrow")
    func setsWeekdayOnToday() {
        let table = Self.table(on: 24, isToday: true)
        let set = Self.date(25, 6, 46)

        #expect(table.shownSet == MoonEvent(date: set, azimuth: 301))
        #expect(table.set.title == "↓ Sets Wed")
        #expect(table.set.detail == .time(Self.formatter.timeText(set, in: Self.zone), timeZone: nil, direction: "301° WNW"))
        #expect(table.set.accessibilityLabel.hasPrefix("Moonset tomorrow at 6:46\u{202F}AM"))
    }

    /// Nov 25, 2026 is a Wednesday. Dec 23's card said "tomorrow" about
    /// Dec 24, which only makes sense while it's today.
    @Test("Any other day names the weekday of the next-morning set")
    func setsWeekdayOnOtherDays() {
        let table = Self.table(on: 24, isToday: false)

        #expect(table.set.title == "↓ Sets Wed")
        #expect(table.set.accessibilityLabel.hasPrefix("Moonset Wednesday at 6:46\u{202F}AM"))
    }

    @Test("This morning's set, from the trip before, is never shown")
    func neverStartsWithASet() {
        let table = Self.table(on: 24)
        #expect(table.shownSet?.date != Self.date(24, 6, 46))
    }

    @Test("A set later the same day keeps the plain Moonset label")
    func setsSameDay() {
        let table = Self.table(on: 24, service: TripMoonService(riseHour: 3, setHour: 15))

        #expect(table.set.title == "↓ Moonset")
        #expect(table.shownSet?.date == Self.date(24, 15))
        #expect(table.set.accessibilityLabel.hasPrefix("Moonset at 3:00\u{202F}PM"))
    }

    // MARK: - Phase header

    @Test("A full moon on the day names the header, so it matches the footnote")
    func exactPhaseNamesHeader() {
        let fullDay = Self.table(on: 24)
        #expect(fullDay.phaseName == "Full Moon")
        #expect(fullDay.illuminationText == "99% lit")
        #expect(fullDay.phaseAccessibilityLabel.hasPrefix("Full Moon,"))

        #expect(Self.table(on: 23).phaseName == "Waning Gibbous")
    }
}

/// Each day: a rise at `riseHour` (58°) and a set at `setHour` (301°), so an
/// evening rise sets the next morning; a full moon on Nov 24.
private struct TripMoonService: MoonService {

    var riseHour = 16
    var riseMinute = 42
    var setHour = 6
    var setMinute = 46

    init() {}

    init(riseHour: Int, setHour: Int) {
        self.riseHour = riseHour
        riseMinute = 0
        self.setHour = setHour
        setMinute = 0
    }

    private func calendar(_ timeZone: TimeZone) -> Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        return calendar
    }

    func exactPrincipalPhase(on date: Date, in timeZone: TimeZone) -> MoonPhase? {
        calendar(timeZone).component(.day, from: date) == 24 ? .full : nil
    }

    func moonDay(for place: Place, on date: Date) -> MoonDay {
        let calendar = calendar(place.timeZone)
        let start = calendar.startOfDay(for: date)
        let rise = calendar.date(bySettingHour: riseHour, minute: riseMinute, second: 0, of: start) ?? start
        let set = calendar.date(bySettingHour: setHour, minute: setMinute, second: 0, of: start) ?? start
        return MoonDay(
            place: place,
            rise: MoonEvent(date: rise, azimuth: 58),
            set: MoonEvent(date: set, azimuth: 301),
            phase: .waningGibbous,
            phaseAngle: 190,
            illumination: 0.99
        )
    }

    func moonPosition(for place: Place, at date: Date) -> MoonPosition {
        MoonPosition(azimuth: 0, isUp: false)
    }

    func moonPass(for place: Place, containing date: Date) -> MoonPass? { nil }

    func nextMoonrise(for place: Place, after date: Date) -> MoonEvent? { nil }
}
