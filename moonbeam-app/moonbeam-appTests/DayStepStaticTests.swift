//
//  DayStepStaticTests.swift
//  moonbeam-appTests
//

import SwiftUI
import Testing
import UIKit
@testable import moonbeam_app

/// COMPASS-1.1.md §9.22: stepping days moves nothing that hasn't changed.
/// The title's words keep their size and place, and the card its height.
@Suite("Static between days", .timeLimit(.minutes(1)))
@MainActor
struct DayStepStaticTests {

    nonisolated private static let iPhone17Width: CGFloat = 402
    nonisolated private static let se3Width: CGFloat = 375
    /// Under a pixel at 3×.
    private static let tolerance: CGFloat = 0.3
    /// Steps from Dec 23: the rest of the year.
    private static let stepsToYearEnd = 8

    /// Irvine, detected, on the real engine.
    private static func makeViewModel(month: Int, day: Int, hour: Int, minute: Int) throws -> LocationViewModel {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = Place.irvine.timeZone
        let now = try #require(calendar.date(
            from: DateComponents(year: 2026, month: month, day: day, hour: hour, minute: minute)
        ))
        let here = Place(
            name: "Irvine",
            region: "CA",
            latitude: Place.irvine.latitude,
            longitude: Place.irvine.longitude,
            timeZone: Place.irvine.timeZone,
            isCurrentLocation: true
        )
        let viewModel = LocationViewModel(
            locationService: FakeLocationService(authorizationState: .authorized, placeResult: .success(here)),
            placeSearch: FakePlaceSearchService(),
            placeStore: InMemoryPlaceStore(),
            moonService: AstronomyEngineMoonService(),
            headingService: FakeHeadingService(),
            deviceTimeZone: Place.irvine.timeZone,
            now: { now }
        )
        viewModel.select(here)
        return viewModel
    }

    @Test("The city keeps its exact place and size on every date", arguments: [iPhone17Width, se3Width])
    func titleStaysPut(width: CGFloat) async throws {
        let viewModel = try Self.makeViewModel(month: 12, day: 23, hour: 0, minute: 30)
        let probe = TitleProbe()
        let scene = try #require(UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }.first)
        let window = UIWindow(windowScene: scene)
        window.frame = CGRect(x: 0, y: 0, width: width, height: 874)
        window.rootViewController = UIHostingController(rootView:
            MadlibSentence(viewModel: viewModel) { kind, frames in
                if kind == .place { probe.place = frames } else { probe.date = frames }
            }
            .padding(.horizontal, Theme.Metrics.screenMargin)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .environment(\.dynamicTypeSize, .large)
        )
        window.makeKeyAndVisible()
        defer { window.isHidden = true }
        // The tokens report once drawn, which a busy Mac can delay.
        let deadline = ContinuousClock.now.advanced(by: .seconds(5))
        while (probe.place.isEmpty || probe.date.isEmpty) && ContinuousClock.now < deadline {
            try await Task.sleep(for: .milliseconds(16))
        }
        try await Task.sleep(for: .milliseconds(250))
        let resting = try #require(probe.place.first)
        let restingDate = try #require(probe.date.first)

        for step in 1...Self.stepsToYearEnd {
            viewModel.nextDay()
            try await Task.sleep(for: .milliseconds(150))
            let place = try #require(probe.place.first)
            let date = try #require(probe.date.first)
            #expect(abs(place.minX - resting.minX) < Self.tolerance, "step \(step): \(place) vs \(resting)")
            #expect(abs(place.width - resting.width) < Self.tolerance, "step \(step): \(place) vs \(resting)")
            #expect(abs(place.minY - resting.minY) < Self.tolerance, "step \(step): \(place) vs \(resting)")
            #expect(abs(date.minX - restingDate.minX) < Self.tolerance, "step \(step): the calendar icon moved")
            #expect(probe.date.count == 1, "step \(step): the date wrapped")
        }
    }

    @Test("The card keeps its height, with and without the LIVE line", arguments: [
        (12, 23, 0, 30), (12, 25, 9, 45), (10, 1, 7, 53), (10, 8, 12, 0),
    ])
    func cardHeightStaysPut(month: Int, day: Int, hour: Int, minute: Int) throws {
        let viewModel = try Self.makeViewModel(month: month, day: day, hour: hour, minute: minute)
        let resting = try Self.cardHeight(viewModel)
        for step in 1...Self.stepsToYearEnd - 1 {
            viewModel.nextDay()
            let height = try Self.cardHeight(viewModel)
            #expect(abs(height - resting) < Self.tolerance, "\(month)/\(day) + \(step): \(height) vs \(resting)")
        }
    }

    @Test("A new place doesn't keep the last one's room")
    func footnoteResetsWithPlace() throws {
        let viewModel = try Self.makeViewModel(month: 12, day: 23, hour: 0, minute: 30)
        #expect(viewModel.compass.todayFootnote?.isLive == true)
        viewModel.nextDay()
        #expect(viewModel.compass.todayFootnote?.isLive == true)
        viewModel.select(.marVista)
        #expect(viewModel.compass.todayFootnote?.isLive != true || viewModel.isOnToday)
    }

    private static func cardHeight(_ viewModel: LocationViewModel) throws -> CGFloat {
        let table = try #require(viewModel.moonTable)
        let width = iPhone17Width - 2 * Theme.Metrics.screenMargin
        let renderer = ImageRenderer(
            content: MoonCard(viewModel: viewModel, table: table)
                .environment(\.dynamicTypeSize, .large)
                .frame(width: width)
        )
        renderer.proposedSize = ProposedViewSize(width: width, height: nil)
        renderer.scale = 3
        return try #require(renderer.uiImage).size.height
    }
}

@MainActor
private final class TitleProbe {
    var place: [CGRect] = []
    var date: [CGRect] = []
}
