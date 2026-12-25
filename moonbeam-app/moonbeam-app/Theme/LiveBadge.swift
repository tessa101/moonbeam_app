//
//  LiveBadge.swift
//  moonbeam-app
//

import SwiftUI

/// The radio-style "● LIVE" badge for last night's moon, still up after
/// midnight (DAY-TRIP.md §4b): an amber pill whose dot pulses. With Reduce
/// Motion the dot holds still with a steady ring.
///
/// Decorative for VoiceOver: whatever carries it says "Live" in its own
/// label.
struct LiveBadge: View {

    /// The card's line uses the small one; the dialog the regular.
    var isSmall = false

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var isPulsing = false

    // MARK: - Constants

    private static let dotSize: CGFloat = 7
    private static let spacing: CGFloat = 6
    private static let paddingHorizontal: CGFloat = 10
    private static let smallPaddingHorizontal: CGFloat = 8
    private static let paddingVertical: CGFloat = 5
    private static let smallPaddingVertical: CGFloat = 3
    private static let letterSpacing: CGFloat = 1.4
    private static let fillOpacity = 0.14
    private static let ringOpacity = 0.4
    private static let pulseScale: CGFloat = 2.2
    private static let pulseDuration = 1.6
    private static let steadyRingWidth: CGFloat = 3

    var body: some View {
        HStack(spacing: Self.spacing) {
            Circle()
                .fill(Theme.Colors.accent)
                .frame(width: Self.dotSize, height: Self.dotSize)
                .background {
                    if reduceMotion {
                        Circle()
                            .stroke(Theme.Colors.accent.opacity(Self.ringOpacity), lineWidth: Self.steadyRingWidth)
                    } else {
                        Circle()
                            .fill(Theme.Colors.accent.opacity(Self.ringOpacity))
                            .scaleEffect(isPulsing ? Self.pulseScale : 1)
                            .opacity(isPulsing ? 0 : 1)
                    }
                }
            Text(LastNightMoon.badgeText)
                .font(Theme.Fonts.label)
                .tracking(Self.letterSpacing)
        }
        .foregroundStyle(Theme.Colors.accent)
        .padding(.horizontal, isSmall ? Self.smallPaddingHorizontal : Self.paddingHorizontal)
        .padding(.vertical, isSmall ? Self.smallPaddingVertical : Self.paddingVertical)
        .background(Theme.Colors.accent.opacity(Self.fillOpacity), in: Capsule())
        .overlay { Capsule().strokeBorder(Theme.Colors.accent, lineWidth: Theme.Metrics.hairline) }
        .fixedSize()
        .accessibilityHidden(true)
        .onAppear {
            guard !reduceMotion else { return }
            withAnimation(.easeOut(duration: Self.pulseDuration).repeatForever(autoreverses: false)) {
                isPulsing = true
            }
        }
    }
}
