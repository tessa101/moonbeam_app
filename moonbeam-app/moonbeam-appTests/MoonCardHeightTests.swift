//
//  MoonCardHeightTests.swift
//  moonbeam-appTests
//

import SwiftUI
import Testing
@testable import moonbeam_app

/// COMPASS-1.1.md §9.14: the moon card is the same height with the moon up
/// (three columns) as down at standard text size, so nothing below it
/// moves when the moon rises or sets. AX sections grow to fit their actual
/// content (DESIGN-1.1 §4). Rendered for real with `ImageRenderer`
/// at the card's width on the iPhone 17 and the SE 3.
@Suite("Moon card height")
@MainActor
struct MoonCardHeightTests {

    // MARK: - Fixtures

    /// The card's width: the screen less the 20 pt margins.
    nonisolated private static let iPhone17CardWidth: CGFloat = 362
    nonisolated private static let se3CardWidth: CGFloat = 335

    /// Sat, Oct 3, 2026: no moonrise in Irvine.
    private static let noRiseDay = 3
    /// About a line of the card's detail text, with its spacing.
    private static let oneTextLine: CGFloat = 20

    private static let zone = Place.irvine.timeZone

    private static func time(_ day: Int, _ hour: Int, _ minute: Int) -> Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = zone
        return calendar.date(from: DateComponents(year: 2026, month: 10, day: day, hour: hour, minute: minute))
            ?? Date(timeIntervalSince1970: 0)
    }

    /// The design's sky (as `MoonCard`'s previews): Irvine, detected, 7:53 AM
    /// on Fri, Oct 2; moonrise 11:10 PM, moonset 1:28 PM; the moon at 266°.
    /// Up means today's own moon, which rose at 12:20 AM: last night's would
    /// be the LIVE line instead (DAY-TRIP.md §4c).
    private static func makeViewModel(isMoonUp: Bool) -> LocationViewModel {
        let now = time(2, 7, 53)
        let here = Place(
            name: "Irvine",
            region: "CA",
            latitude: Place.irvine.latitude,
            longitude: Place.irvine.longitude,
            timeZone: zone,
            isCurrentLocation: true
        )
        let rise = isMoonUp ? time(2, 0, 20) : time(2, 23, 10)
        let moon = FakeMoonService(
            rise: MoonEvent(date: rise, azimuth: 57),
            set: MoonEvent(date: time(2, 13, 28), azimuth: 304),
            phaseAngle: 270,
            illumination: 0.53,
            position: MoonPosition(azimuth: 266, altitude: 23, isUp: isMoonUp),
            pass: MoonPass(
                rise: MoonEvent(date: time(2, 0, 20), azimuth: 56),
                set: MoonEvent(date: time(2, 13, 28), azimuth: 304),
                path: [56, 304]
            )
        )
        moon.nextRise = MoonEvent(date: now.addingTimeInterval(34 * 60), azimuth: 57)
        let viewModel = LocationViewModel(
            locationService: FakeLocationService(authorizationState: .authorized, placeResult: .success(here)),
            placeSearch: FakePlaceSearchService(),
            placeStore: InMemoryPlaceStore(),
            moonService: moon,
            headingService: FakeHeadingService(),
            deviceTimeZone: zone,
            now: { now }
        )
        viewModel.select(here)
        return viewModel
    }

    private static func cardHeight(isMoonUp: Bool, width: CGFloat, size: DynamicTypeSize) throws -> CGFloat {
        try render(makeViewModel(isMoonUp: isMoonUp), width: width, size: size)
    }

    private static func render(
        _ viewModel: LocationViewModel,
        width: CGFloat,
        size: DynamicTypeSize,
        scale: CGFloat = 1
    ) throws -> CGFloat {
        let table = try #require(viewModel.moonTable)
        let renderer = ImageRenderer(
            content: MoonCard(viewModel: viewModel, table: table)
                .environment(\.dynamicTypeSize, size)
                .frame(width: width)
        )
        renderer.proposedSize = ProposedViewSize(width: width, height: nil)
        renderer.scale = scale
        let image = try #require(renderer.uiImage)
        return image.size.height
    }

    /// Irvine, detected, at 7:53 AM on `day` (Oct 2026), on the real engine.
    private static func realEngineViewModel(day: Int) -> LocationViewModel {
        let now = time(day, 7, 53)
        let here = Place(
            name: "Irvine",
            region: "CA",
            latitude: Place.irvine.latitude,
            longitude: Place.irvine.longitude,
            timeZone: zone,
            isCurrentLocation: true
        )
        let viewModel = LocationViewModel(
            locationService: FakeLocationService(authorizationState: .authorized, placeResult: .success(here)),
            placeSearch: FakePlaceSearchService(),
            placeStore: InMemoryPlaceStore(),
            moonService: AstronomyEngineMoonService(),
            headingService: FakeHeadingService(),
            deviceTimeZone: zone,
            now: { now }
        )
        viewModel.select(here)
        return viewModel
    }

    private static func realEngineCardHeight(day: Int, width: CGFloat) throws -> CGFloat {
        let viewModel = realEngineViewModel(day: day)
        return try render(viewModel, width: width, size: .large)
    }

    // MARK: - Tests

    @Test("Up and down render the same standard-size card height", arguments: [
        (iPhone17CardWidth, DynamicTypeSize.large),
        (se3CardWidth, .large),
    ])
    func upEqualsDown(width: CGFloat, size: DynamicTypeSize) throws {
        let up = try Self.cardHeight(isMoonUp: true, width: width, size: size)
        let down = try Self.cardHeight(isMoonUp: false, width: width, size: size)

        #expect(up == down)
    }

    /// COMPASS-1.1.md §9.16 (5.4.8): "After midnight" at its own size fits
    /// one line and leaves the other columns at full size, so the no-rise
    /// day's card is no taller (nor shorter) than the day before's. Real
    /// engine, Irvine at 7:53 AM, moon up both days.
    @Test("The no-rise explanation can grow the card without compressing its content", arguments: [
        iPhone17CardWidth,
        se3CardWidth,
    ])
    func noRiseDayKeepsHeight(width: CGFloat) throws {
        let normal = try Self.realEngineCardHeight(day: 2, width: width)
        let noRise = try Self.realEngineCardHeight(day: 3, width: width)

        #expect(noRise >= normal)
    }

    /// COMPASS-1.1.md §9.16 item 2: exercise the real card layout across the
    /// full 30-days-either-side stepping range, including Oct 3 and Oct 25 →
    /// 26. Other dates retain the existing two-column height; today may be
    /// taller because 5.11.1 intentionally adds its middle column.
    @Test("Other dates keep the two-column card layout fixed", arguments: [
        iPhone17CardWidth,
        se3CardWidth,
    ])
    func dayStepsKeepLayoutFixed(width: CGFloat) throws {
        let viewModel = Self.realEngineViewModel(day: 3)
        for _ in 0..<30 {
            viewModel.previousDay()
        }

        var heights: [CGFloat] = []
        for offset in -30...30 {
            heights.append(try Self.render(viewModel, width: width, size: .large))
            if offset < 30 {
                viewModel.nextDay()
            }
        }

        // Yesterday's card runs live while its moon is still up, as here, so
        // it matches today's height, not the other dates' (DAY-TRIP.md §4d).
        let todayIndex = 30
        let liveIndices = [todayIndex - 1, todayIndex]
        let otherHeights = heights.enumerated().compactMap { index, height in
            liveIndices.contains(index) ? nil : height
        }
        let expected = try #require(otherHeights.first)
        #expect(otherHeights.allSatisfy { abs($0 - expected) < 0.01 })
        // Today fits its actual middle-column and guidance text; it need
        // not match the historical reserved two-column height.
    }

    /// DAY-TRIP.md §4d: the compass stays put when the card slides from
    /// today's to last night's.
    @Test("Today's card with the LIVE line and last night's live card are the same height", arguments: [
        iPhone17CardWidth,
        se3CardWidth,
    ])
    func lastNightCardKeepsHeight(width: CGFloat) throws {
        // At a phone's scale: at 1x, whole-point rounding wraps text that
        // fits on a real screen.
        let phoneScale: CGFloat = 2
        var comparedDays = 0
        for day in 1...31 {
            let viewModel = Self.realEngineViewModel(day: day)
            guard viewModel.compass.lastNightMoon != nil else { continue }
            let today = try Self.render(viewModel, width: width, size: .large, scale: phoneScale)

            viewModel.previousDay()
            #expect(viewModel.compass.upNow?.isUp == true)
            let lastNight = try Self.render(viewModel, width: width, size: .large, scale: phoneScale)

            // Exact on the iPhone 17 but for the day with no rise of its own.
            // There, and where the SE's narrow columns wrap, the cards may
            // differ by up to a line (DAY-TRIP.md §4e).
            let hasOwnRise = day != Self.noRiseDay
            if width == Self.iPhone17CardWidth, hasOwnRise {
                #expect(today == lastNight, "Oct \(day)")
            } else {
                #expect(abs(today - lastNight) < Self.oneTextLine, "Oct \(day)")
            }
            comparedDays += 1
        }
        #expect(comparedDays > 1)
    }

    @Test("Sat, Oct 3 really has no moonrise; both days have last night's moon still up")
    func realEngineFixture() throws {
        let noRise = try #require(Self.realEngineViewModel(day: 3).moonTable)
        let normal = try #require(Self.realEngineViewModel(day: 2).moonTable)

        guard case .missing = noRise.rise.detail else {
            Issue.record("Expected no moonrise on Sat, Oct 3")
            return
        }
        guard case .time = normal.rise.detail else {
            Issue.record("Expected a moonrise on Fri, Oct 2")
            return
        }
        #expect(Self.realEngineViewModel(day: 3).compass.lastNightMoon != nil)
        #expect(Self.realEngineViewModel(day: 2).compass.lastNightMoon != nil)
    }

    @Test("The setup really is up vs down, today with the compass")
    func fixtureStates() {
        #expect(Self.makeViewModel(isMoonUp: true).compass.upNow?.isUp == true)
        #expect(Self.makeViewModel(isMoonUp: false).compass.upNow?.isUp == false)
    }
}
