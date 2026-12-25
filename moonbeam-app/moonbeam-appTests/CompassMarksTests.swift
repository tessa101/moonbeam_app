//
//  CompassMarksTests.swift
//  moonbeam-appTests
//

import Testing
@testable import moonbeam_app

/// The compass easing from one day to the next (COMPASS-1.1.md §9.21).
@Suite("Compass day ease")
struct CompassMarksTests {

    private static let tolerance = 0.0001

    private static func marks(
        rise: Double? = nil,
        set: Double? = nil,
        moon: Double? = nil,
        arc: CompassArc? = nil
    ) -> CompassMarks {
        var targets: [CompassTarget] = []
        if let rise { targets.append(CompassTarget(kind: .moonrise, azimuth: rise)) }
        if let set { targets.append(CompassTarget(kind: .moonset, azimuth: set)) }
        if let moon { targets.append(CompassTarget(kind: .moon, azimuth: moon)) }
        return CompassMarks(targets: targets, arc: arc)
    }

    private static func mark(_ kind: CompassTarget.Kind, in drawn: CompassDrawnMarks) throws -> CompassDrawnMarks.Mark {
        try #require(drawn.marks.first { $0.target.kind == kind })
    }

    @Test("At rest: exactly the day's own marks, all there")
    func atRest() {
        let day = Self.marks(rise: 60, set: 300, arc: CompassArc(startAzimuth: 60, endAzimuth: 300, moonAzimuth: nil))
        let old = CompassDrawnMarks(new: Self.marks(rise: 80, set: 280))

        let drawn = CompassDrawnMarks(new: day, old: old, remaining: 0)

        #expect(drawn == CompassDrawnMarks(new: day))
        #expect(drawn.marks.map(\.target) == day.targets)
        #expect(drawn.marks.allSatisfy { $0.presence == 1 })
        #expect(drawn.arc?.arc == day.arc)
    }

    @Test("Rise and set turn between the two days, one mark each", arguments: [
        (1.0, 80.0, 280.0), (0.5, 70.0, 290.0), (0.0, 60.0, 300.0),
    ])
    func turns(remaining: Double, rise: Double, set: Double) throws {
        let drawn = CompassDrawnMarks(
            new: Self.marks(rise: 60, set: 300),
            old: CompassDrawnMarks(new: Self.marks(rise: 80, set: 280)),
            remaining: remaining
        )
        #expect(drawn.marks.count == 2)
        #expect(abs(try Self.mark(.moonrise, in: drawn).target.azimuth - rise) < Self.tolerance)
        #expect(abs(try Self.mark(.moonset, in: drawn).target.azimuth - set) < Self.tolerance)
    }

    @Test("Across north, the short way")
    func acrossNorth() throws {
        let drawn = CompassDrawnMarks(
            new: Self.marks(rise: 10),
            old: CompassDrawnMarks(new: Self.marks(rise: 350)),
            remaining: 0.5
        )
        let azimuth = try Self.mark(.moonrise, in: drawn).target.azimuth
        #expect(CompassLock.angularDistance(azimuth, 0) < Self.tolerance)
    }

    @Test("The live moon fades out, with its label, and rise and set dim")
    func moonLeaves() throws {
        let tomorrow = Self.marks(rise: 60, set: 300)
        let drawn = CompassDrawnMarks(
            new: tomorrow,
            old: CompassDrawnMarks(new: Self.marks(rise: 60, set: 300, moon: 140)),
            remaining: 0.25
        )
        #expect(try Self.mark(.moon, in: drawn).presence == 0.25)
        #expect(try Self.mark(.moonrise, in: drawn).lit == 0.25)
        #expect(drawn.leavingLabels(for: tomorrow.targets) == [.moon: "Now"])
    }

    @Test("A day with no moonrise: its mark and the arc fade rather than vanish")
    func riseAndArcLeave() throws {
        let arc = CompassArc(startAzimuth: 60, endAzimuth: 300, moonAzimuth: nil)
        let drawn = CompassDrawnMarks(
            new: Self.marks(set: 300),
            old: CompassDrawnMarks(new: Self.marks(rise: 60, set: 300, arc: arc)),
            remaining: 0.5
        )
        #expect(try Self.mark(.moonrise, in: drawn).presence == 0.5)
        #expect(drawn.arc?.presence == 0.5)
        #expect(drawn.arc?.arc == arc)
    }

    @Test("An arc that goes anticlockwise keeps doing so; one that turns round just shows")
    func arcDirections() throws {
        let sydney = CompassArc(startAzimuth: 60, endAzimuth: -60, moonAzimuth: nil)
        let next = CompassArc(startAzimuth: 70, endAzimuth: -70, moonAzimuth: nil)
        let eased = CompassDrawnMarks(
            new: Self.marks(arc: next),
            old: CompassDrawnMarks(new: Self.marks(arc: sydney)),
            remaining: 0.5
        )
        #expect(eased.arc?.arc == CompassArc(startAzimuth: 65, endAzimuth: -65, moonAzimuth: nil))

        let north = CompassArc(startAzimuth: 60, endAzimuth: 300, moonAzimuth: nil)
        let turned = CompassDrawnMarks(
            new: Self.marks(arc: north),
            old: CompassDrawnMarks(new: Self.marks(arc: sydney)),
            remaining: 0.5
        )
        #expect(turned.arc?.arc == north)
    }

    @Test("A step taken mid-ease starts from what's on screen")
    func interrupted() throws {
        let first = CompassDrawnMarks(new: Self.marks(rise: 80, moon: 140))
        let midway = CompassDrawnMarks(new: Self.marks(rise: 60), old: first, remaining: 0.5)
        let restarted = CompassDrawnMarks(new: Self.marks(rise: 40), old: midway, remaining: 1)

        #expect(try Self.mark(.moonrise, in: restarted) == Self.mark(.moonrise, in: midway))
        #expect(try Self.mark(.moon, in: restarted) == Self.mark(.moon, in: midway))
    }
}
