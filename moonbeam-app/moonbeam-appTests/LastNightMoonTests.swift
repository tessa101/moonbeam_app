//
//  LastNightMoonTests.swift
//  moonbeam-appTests
//

import Foundation
import Testing
@testable import moonbeam_app

/// After midnight, while the previous day's moon is still up (DAY-TRIP.md
/// §4b): today's card keeps today's own trip and carries a LIVE line, the
/// dialog shows once that day, and yesterday's card runs live. Real engine,
/// Los Angeles, Wed Dec 23 2026 at 12:30 AM: the moon that rose Tue 3:20 PM
/// sets about 6:42 AM.
@MainActor
@Suite("Last night's moon", .timeLimit(.minutes(1)))
struct LastNightMoonTests {

    // MARK: - Fixtures

    private static let losAngelesZone = TimeZone(identifier: "America/Los_Angeles") ?? .gmt

    private static let losAngeles = Place(
        name: "Los Angeles",
        locality: "Los Angeles",
        region: "CA",
        country: "United States",
        latitude: 34.00,
        longitude: -118.43,
        timeZone: losAngelesZone,
        isCurrentLocation: true
    )

    private static func date(_ day: Int, _ hour: Int, _ minute: Int) -> Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = losAngelesZone
        let components = DateComponents(year: 2026, month: 12, day: day, hour: hour, minute: minute)
        return calendar.date(from: components) ?? Date(timeIntervalSince1970: 0)
    }

    private static func makeViewModel(
        at moment: Date,
        store: InMemoryOnboardingStore = InMemoryOnboardingStore()
    ) -> LocationViewModel {
        LocationViewModel(
            locationService: FakeLocationService(authorizationState: .authorized, placeResult: .success(losAngeles)),
            placeSearch: FakePlaceSearchService(),
            placeStore: InMemoryPlaceStore(),
            moonService: AstronomyEngineMoonService(),
            headingService: FakeHeadingService(),
            onboardingStore: store,
            connectivity: FakeConnectivityService(),
            deviceTimeZone: losAngelesZone,
            now: { moment }
        )
    }

    // MARK: - Wording

    @Test("Line, dialog and VoiceOver text from the set")
    func wording() {
        let formatter = UpNowFormatter(locale: Locale(identifier: "en_US"))
        let set = MoonEvent(date: Self.date(23, 6, 42), azimuth: 298)

        let lastNight = formatter.lastNight(set: set, in: Self.losAngelesZone)

        #expect(lastNight.lineText == "Last night's moon still up. Sets at 6:42\u{202F}AM.")
        #expect(lastNight.dialogBody == "It sets at 6:42\u{202F}AM today, in the WNW.")
        #expect(lastNight.accessibilityLabel.contains("west-northwest"))
        #expect(lastNight.setDate == set.date)
    }

    @Test("The once-a-day key is the place's calendar day")
    func dayKey() {
        #expect(LocationViewModel.dayKey(for: Self.date(23, 0, 30), in: Self.losAngelesZone) == "2026-12-23")
    }

    // MARK: - Today after midnight

    @Test("12:30 AM: today keeps its own trip, with a LIVE line")
    func todayKeepsItsTrip() async {
        let viewModel = Self.makeViewModel(at: Self.date(23, 0, 30))
        await viewModel.start()

        let lastNight = viewModel.compass.lastNightMoon
        #expect(lastNight != nil)
        #expect(lastNight?.lineText.hasPrefix("Last night's moon still up. Sets at 6:4") == true)
        // Up now is about today's own trip, which hasn't risen yet.
        #expect(viewModel.compass.upNow?.isUp == false)
    }

    @Test("No rise of its own today: a countdown, never \"Set for today\" over the LIVE line")
    func noRiseToday() {
        let formatter = UpNowFormatter(locale: Locale(identifier: "en_US"))

        let upNow = formatter.down(
            nextRise: Self.date(24, 0, 20),
            lastNightsMoonIsUp: true,
            at: Self.date(23, 7, 53),
            in: Self.losAngelesZone
        )

        #expect(upNow.title == UpNowFormatter.notUpYetTitle)
        #expect(upNow.detail == "in 16h 27m")
    }

    @Test("The dialog shows once that day")
    func dialogOncePerDay() async {
        let store = InMemoryOnboardingStore()
        let viewModel = Self.makeViewModel(at: Self.date(23, 0, 30), store: store)
        await viewModel.start()

        viewModel.lastNightMoonDidAppear()
        #expect(viewModel.isLastNightDialogPresented)
        #expect(store.lastNightPromptDay == "2026-12-23")

        viewModel.dismissLastNightDialog()
        viewModel.lastNightMoonDidAppear()
        #expect(!viewModel.isLastNightDialogPresented)

        let relaunched = Self.makeViewModel(at: Self.date(23, 1, 15), store: store)
        await relaunched.start()
        relaunched.lastNightMoonDidAppear()
        #expect(!relaunched.isLastNightDialogPresented)
    }

    @Test("See last night's card: yesterday, running live")
    func seeLastNightCard() async {
        let viewModel = Self.makeViewModel(at: Self.date(23, 0, 30))
        await viewModel.start()
        viewModel.lastNightMoonDidAppear()

        viewModel.seeLastNightCard()

        // Today's card is still there to slide away.
        #expect(!viewModel.isLastNightDialogPresented)
        #expect(viewModel.lastNightMove == .fromDialog)
        #expect(viewModel.isOnToday)

        viewModel.showLastNightCard()

        #expect(viewModel.lastNightMove == nil)
        #expect(!viewModel.isOnToday)
        #expect(viewModel.compass.upNow?.isUp == true)
        #expect(viewModel.compass.guidance?.hasPrefix("Last night's moon still up.") == true)
    }

    @Test("The LIVE line moves one day back, however often it's tapped")
    func openLastNightCardOnce() async {
        let viewModel = Self.makeViewModel(at: Self.date(23, 0, 30))
        await viewModel.start()

        viewModel.openLastNightCard()
        viewModel.openLastNightCard()
        #expect(viewModel.lastNightMove == .fromLiveLine)

        viewModel.showLastNightCard()
        viewModel.showLastNightCard()
        #expect(viewModel.dateLabel.contains("Dec 22"))
    }

    @Test("A day change during the slide wins")
    func dayChangeDuringMove() async {
        let viewModel = Self.makeViewModel(at: Self.date(23, 0, 30))
        await viewModel.start()

        viewModel.openLastNightCard()
        viewModel.nextDay()
        viewModel.showLastNightCard()

        #expect(viewModel.lastNightMove == nil)
        #expect(viewModel.dateLabel.contains("Dec 24"))
    }

    @Test("The slide waits for the dialog to fade, not for the LIVE line")
    func slideDelay() {
        #expect(LastNightCardSlide.startDelay(for: .fromDialog) == LastNightCardSlide.dialogFadeDuration)
        #expect(LastNightCardSlide.startDelay(for: .fromLiveLine) == 0)
    }

    @Test("6:50 AM: it has set, so no LIVE line and no dialog")
    func afterItSets() async {
        let viewModel = Self.makeViewModel(at: Self.date(23, 6, 50))
        await viewModel.start()

        #expect(viewModel.compass.lastNightMoon == nil)
        viewModel.lastNightMoonDidAppear()
        #expect(!viewModel.isLastNightDialogPresented)
    }

    @Test("Evening, today's own moon up: no LIVE line")
    func eveningOwnMoon() async {
        let viewModel = Self.makeViewModel(at: Self.date(23, 21, 0))
        await viewModel.start()

        #expect(viewModel.compass.lastNightMoon == nil)
        #expect(viewModel.compass.upNow?.isUp == true)
    }
}
