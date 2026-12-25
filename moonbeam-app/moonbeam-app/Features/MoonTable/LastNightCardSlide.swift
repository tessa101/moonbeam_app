//
//  LastNightCardSlide.swift
//  moonbeam-app
//

import SwiftUI

/// Going from today's card to last night's (DAY-TRIP.md §4d): today's card
/// slides off to the right, then last night's slides in from the left, the
/// ‹ side, so it reads as stepping back a day. Without it the whole card
/// changed in one frame.
///
/// One card moves out and back rather than two side by side: `MoonCard`
/// draws from the live view model, so a second copy of the old day would
/// show the new day's values as it left. The day changes while the card is
/// off screen. Reduce Motion: a fade out and in, with no movement.
///
/// No logic: `LocationViewModel.lastNightMove` starts it, and
/// `showLastNightCard()` changes the day.
struct LastNightCardSlide: ViewModifier {

    // MARK: - Timings (proposed; tune on the device)

    static let leaveDuration: TimeInterval = 0.22
    static let arriveDuration: TimeInterval = 0.38
    /// From the dialog, the card waits for it to fade so the slide is seen.
    static let dialogFadeDuration: TimeInterval = 0.25

    static func startDelay(for move: LocationViewModel.LastNightMove) -> TimeInterval {
        move == .fromDialog ? dialogFadeDuration : 0
    }

    // MARK: - Modifier

    let move: LocationViewModel.LastNightMove?
    let showLastNightCard: () -> Void

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// Where the card is: 0 in place, 1 off to the right, −1 off to the left.
    @State private var position: CGFloat = 0
    @State private var width: CGFloat = 0

    func body(content: Content) -> some View {
        content
            // As in `ContentLoadIn`: without it the parts built in
            // `ViewThatFits` don't move with the card.
            .geometryGroup()
            .onGeometryChange(for: CGFloat.self) { $0.size.width } action: { width = $0 }
            .offset(x: reduceMotion ? 0 : position * travel)
            .opacity(reduceMotion ? 1 - abs(position) : 1)
            .allowsHitTesting(move == nil)
            .onChange(of: move) { _, move in
                guard let move else { return }
                Task { await slide(move) }
            }
    }

    /// The card's width and both screen margins, so it clears the edge.
    private var travel: CGFloat {
        width + 2 * Theme.Metrics.screenMargin
    }

    /// Not cancellable part way: once it starts, the day always changes and
    /// the card always ends in place.
    private func slide(_ move: LocationViewModel.LastNightMove) async {
        try? await Task.sleep(for: .seconds(Self.startDelay(for: move)))
        withAnimation(.easeIn(duration: Self.leaveDuration)) {
            position = 1
        }
        try? await Task.sleep(for: .seconds(Self.leaveDuration))

        // Outside the transaction, so the compass still moves its markers to
        // the new day its own way.
        showLastNightCard()
        var transaction = Transaction()
        transaction.disablesAnimations = true
        withTransaction(transaction) {
            position = -1
        }
        // Lets the off-screen position land before animating from it, as in
        // `ContentLoadIn`.
        await Task.yield()
        withAnimation(.easeOut(duration: Self.arriveDuration)) {
            position = 0
        }
    }
}
