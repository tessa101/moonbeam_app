//
//  CompassMarks.swift
//  moonbeam-app
//

import Foundation

/// What the dial shows for one day: its targets, its arc and the live
/// Moon's phase.
///
/// `nonisolated`: an inert value, like `CompassTarget`.
nonisolated struct CompassMarks: Equatable {
    var targets: [CompassTarget] = []
    var arc: CompassArc?
    var moonGlyph: PhaseGlyphGeometry?
}

/// A step from one day to another in the same place (COMPASS-1.1.md §9.21):
/// the day the dial eases away from. A new `generation` starts a new ease.
nonisolated struct CompassDayEase: Equatable {

    let generation: Int
    let from: CompassMarks

    static let duration: TimeInterval = 0.5
}

/// The marks as drawn at one moment of a day step's ease. There's only ever
/// one of each: a mark both days have turns round the dial to its new
/// bearing, and one only one day has (the live Moon) fades.
///
/// `nonisolated`: pure geometry, testable without a view.
nonisolated struct CompassDrawnMarks: Equatable {

    struct Mark: Equatable {
        var target: CompassTarget
        /// 1 lit, 0 dimmed (a passed moonrise, or a day the moon isn't up).
        var lit: Double
        /// 1 there, 0 gone.
        var presence: Double
    }

    struct Arc: Equatable {
        var arc: CompassArc
        /// 1 the moon is on it, 0 the dimmed next pass.
        var lit: Double
        var presence: Double
    }

    private(set) var marks: [Mark]
    private(set) var arc: Arc?
    private(set) var moonGlyph: PhaseGlyphGeometry?

    /// Labels for the marks that are fading out: not among `targets`.
    func leavingLabels(for targets: [CompassTarget]) -> [CompassTarget.Kind: String] {
        let leaving = marks.map(\.target.kind).filter { kind in !targets.contains { $0.kind == kind } }
        return Dictionary(uniqueKeysWithValues: leaving.map { ($0, CompassTargetLabels.text(for: $0)) })
    }

    /// - Parameter remaining: 1 at the start of the ease (all `old`), 0 at
    ///   rest (all `new`).
    init(new: CompassMarks, old: CompassDrawnMarks? = nil, remaining: Double = 0) {
        let new0 = Self.marks(of: new)
        guard let old, remaining > 0 else {
            marks = new0
            arc = new.arc.map { Arc(arc: $0, lit: Self.lit($0), presence: 1) }
            moonGlyph = new.moonGlyph
            return
        }
        let staying = new0.map { mark in
            guard let before = old.marks.first(where: { $0.target.kind == mark.target.kind }) else {
                return Mark(target: mark.target, lit: mark.lit, presence: 1 - remaining)
            }
            let azimuth = mark.target.azimuth
                + Self.shortTurn(from: mark.target.azimuth, to: before.target.azimuth) * remaining
            return Mark(
                target: CompassTarget(kind: mark.target.kind, azimuth: azimuth, hasPassed: mark.target.hasPassed),
                lit: Self.mix(mark.lit, before.lit, remaining),
                presence: Self.mix(1, before.presence, remaining)
            )
        }
        let leaving = old.marks
            .filter { before in !new0.contains { $0.target.kind == before.target.kind } }
            .map { Mark(target: $0.target, lit: $0.lit, presence: $0.presence * remaining) }
        marks = staying + leaving
        arc = Self.arc(new: new.arc, old: old.arc, remaining: remaining)
        moonGlyph = new.targets.contains { $0.kind == .moon } ? new.moonGlyph : old.moonGlyph ?? new.moonGlyph
    }

    // MARK: - Parts

    private static func marks(of day: CompassMarks) -> [Mark] {
        let isMoonUp = day.targets.contains { $0.kind == .moon }
        return day.targets.map {
            Mark(target: $0, lit: isMoonUp && !$0.hasPassed ? 1 : 0, presence: 1)
        }
    }

    private static func arc(new: CompassArc?, old: Arc?, remaining: Double) -> Arc? {
        guard let new else {
            return old.map { Arc(arc: $0.arc, lit: $0.lit, presence: $0.presence * remaining) }
        }
        guard let oldArc = old?.arc, let old else {
            return Arc(arc: new, lit: lit(new), presence: 1 - remaining)
        }
        // The other way round the sky (the tropics): nothing sensible lies
        // between the two, so the new one just shows.
        guard (new.endAzimuth < new.startAzimuth) == (oldArc.endAzimuth < oldArc.startAzimuth) else {
            return Arc(arc: new, lit: lit(new), presence: 1)
        }
        let start = new.startAzimuth + shortTurn(from: new.startAzimuth, to: oldArc.startAzimuth) * remaining
        let end = new.endAzimuth + shortTurn(from: new.endAzimuth, to: oldArc.endAzimuth) * remaining
        // The old seam, on the new arc's unwrapped scale.
        let oldSeam = oldArc.moonAzimuth.map {
            $0 + new.startAzimuth + shortTurn(from: new.startAzimuth, to: oldArc.startAzimuth) - oldArc.startAzimuth
        }
        return Arc(
            arc: CompassArc(startAzimuth: start, endAzimuth: end, moonAzimuth: new.moonAzimuth ?? oldSeam),
            lit: mix(lit(new), old.lit, remaining),
            presence: mix(1, old.presence, remaining)
        )
    }

    private static func lit(_ arc: CompassArc) -> Double {
        arc.moonAzimuth == nil ? 0 : 1
    }

    private static func mix(_ new: Double, _ old: Double, _ remaining: Double) -> Double {
        new + (old - new) * remaining
    }

    private static let fullTurn = 360.0

    /// The signed degrees from one bearing to another, the short way.
    private static func shortTurn(from start: Double, to end: Double) -> Double {
        (end - start).remainder(dividingBy: fullTurn)
    }
}
