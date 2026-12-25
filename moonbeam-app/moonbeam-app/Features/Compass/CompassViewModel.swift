//
//  CompassViewModel.swift
//  moonbeam-app
//

import Foundation
import Observation

/// The live compass under the moon table (COMPASS.md).
///
/// Decides whether the compass shows (§2), which targets it offers (§1), what
/// it's locked onto, and when the sensors run. It never reads location state
/// itself: `LocationViewModel` pushes a `CompassContext` whenever the place,
/// day or permission changes.
///
/// **Sensors run only while all three hold:** the compass is shown (§2), it's
/// on screen (the view reports scroll-in/out) or the pinned bar shows its
/// heading (COMPASS-1.1.md §9.6), and the app is in the foreground. While they run, a task holds the heading stream and iterates
/// it; dropping it would end the session (`HeadingService`).
///
/// Main-actor isolated (the project default), like the heading service it
/// drives. Services, the clock and the sleep come in through the initializer
/// so tests run the same logic against fakes.
@Observable
final class CompassViewModel {

    // MARK: - Types

    /// The COMPASS.md §2 states.
    enum Visibility: Equatable {
        /// No place yet, or location is on but nothing has been detected.
        case hidden

        /// Location isn't authorized: the enable-location hint instead.
        case locationOff

        /// The selected place is the detected city. Compass, no note.
        case here

        /// A different city within `nearbyRadiusMeters` of the detected
        /// location. Compass, plus the Nearby note naming both cities.
        case nearby

        /// Further than that. No compass, just the Far message.
        case far

        /// Here and Nearby get the live compass (and its sensors).
        var showsCompass: Bool { self == .here || self == .nearby }
    }

    /// Why accuracy is low, so the user can fix it (COMPASS.md §1, 4.10).
    enum LowAccuracyReason: Equatable {
        /// Precise Location is off for the app: fixable in one tap with the
        /// temporary alert (4.12). For good, only in Settings (4.14).
        case preciseLocationOff

        /// Cause unknown: most often metal, magnets or a charger nearby,
        /// or a magnetometer that needs a figure 8.
        case interference
    }

    // MARK: - Constants

    /// How often the live "Moon" target is recomputed (COMPASS.md §1). The
    /// moon's azimuth moves about a quarter of a degree a minute.
    static let defaultMoonRefreshInterval = Duration.seconds(30)

    /// A day's pass is looked up a minute after its moonrise, when the moon
    /// is safely up by the same rule the service uses.
    static let passLookupDelayAfterRise: TimeInterval = 60

    /// How long the aha line stays before the normal readout (4.12).
    static let preciseConfirmationDuration = Duration.seconds(3)

    private static let metersPerMile = 1_609.344
    private static let nearbyRadiusMiles = 60.0

    /// 60 mi (~97 km). Rise/set bearings depend mostly on latitude, so within
    /// this they differ by well under 1°, inside the ±5° lock (COMPASS.md
    /// §2). Inclusive.
    static let nearbyRadiusMeters = nearbyRadiusMiles * metersPerMile

    // MARK: - Placeholder copy (final copy is in the design pass)

    /// In place of the compass when location is off (COMPASS.md §2).
    static let locationOffHint = "Turn on location to use the compass."

    /// The location-off prompt's one line (LOCATION-OFF-FLOW.md §2, S1:
    /// Tessa's, with no title above it and no final period).
    static let locationPromptBody = "With location on, you'll see the live compass to point your way"

    /// Under Turn On Location: swaps the prompt for the compass guide row.
    static let maybeLaterTitle = "Maybe later"
    static let maybeLaterHint = "Hides this. You can bring it back from the compass guide."


    /// Leads into the existing Location Off flow.
    static let turnOnLocationTitle = "Turn On Location"

    /// How VoiceOver names the live Moon on the dial.
    static let moonNowName = "Moon now"

    /// Shown, and read by VoiceOver, while the heading can't be trusted.
    static let lowAccuracyText = "Compass accuracy is low"

    /// The bottom bar, Precise Location off (COMPASS-1.1.md §9.4; replaces
    /// 4.12's "We think you're near [city]…").
    static let preciseLocationOffText = "Using your approximate location. Precise gives a better reading."

    /// Its only button (4.14, §9.4): iOS's temporary full-accuracy alert,
    /// one tap and no trip to Settings. Lasts this session of use.
    static let usePreciseLocationTitle = "Use Precise"

    /// Replaces the reason line for a moment when Precise Location turns on
    /// with the compass on screen (4.12).
    static let preciseConfirmationText = "There you are! The compass is happy now."

    /// The bottom bar in low accuracy, whatever the cause (COMPASS-1.1.md
    /// §9.4: one line for every reason; replaces 4.10's tip). "Charger"
    /// since the device test, where charging took accuracy to ±27°.
    static let lowAccuracyNote = "Compass accuracy is low. Move away from metal or a charger, or wave your phone in a figure 8."

    /// Over the compass in the Nearby state (4.11): names where you are and
    /// the selected city. Says what it shows, not that it's approximate: at
    /// ≤ 60 mi the error is under 1°.
    static func nearbyText(detected: String, selected: String) -> String {
        "You're in \(detected) but \(selected) is nearby"
    }

    /// In place of the compass beyond the nearby radius (4.11).
    static func farText(selected: String) -> String {
        "You're a bit too far from \(selected) to view the compass accurately"
    }

    // MARK: - Observed state

    private(set) var visibility: Visibility = .hidden

    /// Location is off and the user can turn it on: the prompt (or, after
    /// Maybe later, the guide row) replaces the warning chip. Restricted
    /// (Screen Time, MDM) keeps the chip, since "turn it on" can't help
    /// there. Stored, since `context` isn't observed.
    private(set) var showsLocationOffPrompt = false

    /// `OnboardingStore.locationPromptDismissed`, as last read: re-read on
    /// every `update`, so the DEBUG resets show the prompt again.
    private(set) var isLocationPromptDismissed = false

    /// The guide row was tapped this launch: the prompt again, until Maybe
    /// later. Not persisted (§3.3).
    private(set) var isLocationPromptReopened = false

    /// The prompt's plain ring (§2): the selected day's rise and set, and the
    /// moon if it's today and up. Empty wherever the prompt doesn't show.
    private(set) var ghostGeometry = CompassGhostGeometry.empty

    /// The guide row's state after Maybe later (§3.1): S2 to S6 from the
    /// moon's up/down (the compass's rule), this pass's rise and the next
    /// one. Waiting wherever the prompt doesn't show.
    private(set) var locationGuide = LocationOffGuide.waiting

    /// `nearbyText` in the Nearby state, else `nil`. Never a distance: with
    /// the city names, that would reveal roughly where someone is. Stored
    /// (not derived from `context`, which isn't observed) so moving between
    /// two Nearby cities updates it.
    private(set) var nearbyNote: String?

    /// `farText` in the Far state, else `nil`. Stored for the same reason.
    private(set) var farMessage: String?

    /// Moonrise and moonset for the selected day (when that day has them),
    /// then the moon if it's today and it's up.
    private(set) var targets: [CompassTarget] = []

    /// The moon arc (DESIGN-1.1.md §3.3a): today with the moon up, the pass
    /// it's on; otherwise the pass from the selected day's moonrise. `nil`
    /// with no compass, no moonrise, or no pass found.
    private(set) var arc: CompassArc?

    /// The latest step to another day in the same place, which the dial
    /// eases (COMPASS-1.1.md §9.21). `nil` after anything else that moves the
    /// marks (a new place), which shows at once.
    private(set) var dayEase: CompassDayEase?

    /// The moon card's Up now row (COMPASS-1.1.md §3): today with the
    /// compass shown, from the same position, pass and tick as the Moon
    /// target, so the card and the dial agree. `nil` on other dates and
    /// wherever there's no compass.
    private(set) var upNow: UpNow?

    /// Guidance describes the selected city's today even without a local compass.
    private(set) var guidance: String?

    /// What today's card last said in its bottom line. Kept while another
    /// day shows, so that card can leave the same room and nothing below it
    /// moves (COMPASS-1.1.md §9.22). `nil` for a place whose today hasn't
    /// been shown yet, or with nothing to say.
    private(set) var todayFootnote: TodayFootnote?
    @ObservationIgnored private var guidanceCachePlace: Place?
    @ObservationIgnored private var guidanceCacheDay: Date?
    @ObservationIgnored private var guidancePhase: MoonPhase?
    @ObservationIgnored private var guidanceNextSet: MoonEvent?
    private let moonVoice = MoonVoice()

    /// The latest reading, or `nil` while the sensors are off.
    private(set) var reading: HeadingReading?

    /// Low accuracy, with hysteresis (`CompassAccuracy`): in above 25°, out
    /// below 20°. Stored because the rule depends on the previous state.
    /// Starts, and returns to, low whenever there's no reading.
    private(set) var isLowAccuracy = true

    private(set) var lockedKind: CompassTarget.Kind?

    /// The live Moon marker's phase (§11 Q4, revised): the same lit
    /// fraction and side as the moon card's glyph, from the selected day's
    /// table. Stored, since `context` isn't observed.
    private(set) var moonGlyph: PhaseGlyphGeometry?

    /// The heading and location sensors are running.
    private(set) var isSensing = false

    /// From the context: Precise Location is off for the app.
    private(set) var isPreciseLocationOff = false

    /// The aha line while it shows (4.12), else `nil`. Only on Precise
    /// Location turning on with the compass on screen, never on an ordinary
    /// recovery from low accuracy, which would make it constant.
    private(set) var preciseConfirmation: String?

    /// The bar's note when the sensors last stopped, kept until the next
    /// reading. The bar is an inset, so at large text sizes it can cover the
    /// compass enough to count as off screen; without this, stopping the
    /// sensors cleared the reading, the note went, the compass came back on
    /// screen and the bar flickered in and out.
    private(set) var heldBottomNote: CompassBottomNote?

    /// From the context: something has been detected this session.
    private(set) var hasDetectedPlace = false

    /// Goes up by one each time a lock is acquired, including a switch
    /// straight from one target to another. The view plays the haptic when
    /// it changes (COMPASS.md §1, 4.5), so release and holding stay silent.
    private(set) var lockAcquisitionCount = 0

    /// The Moon has been locked since launch. Its pulse (COMPASS-1.1.md
    /// §5) stops then and doesn't return until the app relaunches; this view
    /// model lives as long as the app does. Locking on rise or set doesn't
    /// count (LOADER.md §12.4.1).
    private(set) var hasLockedMoonThisLaunch = false

    /// The compass's entrance on its latest reload (LOADER.md §12.4). The
    /// location-on hand-over waits on it (LOCATION-OFF-FLOW.md §5.2).
    private(set) var entrance = CompassEntrance.idle {
        didSet { finishLocationOnHandoverIfReady() }
    }

    /// Location just came on (§5.2): the block that was showing, held over
    /// the compass until its entrance is past `.waitingForHeading`. `nil`
    /// otherwise.
    private(set) var locationOnHandover: LocationOffSwap?

    /// Goes up by one each time a hand-over ends with the dial coming in, so
    /// the view can move VoiceOver to the dial once it's in (§3.3).
    private(set) var locationOnCount = 0

    /// The dial's centre is below the fold (the screen's bottom, or a
    /// bottom bar's top), as the screen last reported it.
    private(set) var isDialCentreBelowFold = false

    // MARK: - Dependencies

    private let headingService: any HeadingService
    private let moonService: any MoonService
    private let onboardingStore: any OnboardingStore
    private let now: () -> Date
    private let moonRefreshInterval: Duration
    private let sleep: @Sendable (Duration) async throws -> Void
    private let entranceSleep: @Sendable (Duration) async throws -> Void
    private let reducesMotion: () -> Bool
    private let formatter = CompassFormatter()
    private let upNowFormatter = UpNowFormatter()
    private let guideFormatter = LocationOffGuideFormatter()

    // MARK: - Bookkeeping

    @ObservationIgnored private var context = CompassContext.empty
    @ObservationIgnored private var isOnScreen = false
    @ObservationIgnored private var dayEaseCount = 0

    /// The map sheet is open and running its own heading session (MAP.md
    /// §3.10). The heading service takes one session at a time, so the
    /// compass's sensors pause meanwhile.
    @ObservationIgnored private var isCoveredByMap = false
    @ObservationIgnored private var isInForeground = true

    /// Iterates, and so holds, the heading stream. Non-nil exactly while the
    /// sensors run.
    @ObservationIgnored private var headingTask: Task<Void, Never>?

    /// Ticks the "Moon" target refresh while the sensors run.
    @ObservationIgnored private var guidanceRefreshTask: Task<Void, Never>?
    @ObservationIgnored private var moonRefreshTask: Task<Void, Never>?

    /// Clears `preciseConfirmation` after its few seconds.
    @ObservationIgnored private var preciseConfirmationTask: Task<Void, Never>?

    /// The pass behind `arc`. Kept so the 30 s tick only moves the moon
    /// along it, and only looks the pass up again when the moon rises or sets.
    @ObservationIgnored private var pass: MoonPass?

    /// The pass the moon is on right now, whichever day it rose on. On today
    /// after midnight it can be the previous day's, which today's card and
    /// arc don't show (PRODUCT FR6): then `lastNightMoon` says so.
    @ObservationIgnored private var livePass: MoonPass?

    /// The previous day's moon, still up after midnight, while today is shown:
    /// the card's LIVE line and the once-a-day dialog (DAY-TRIP.md §4b).
    private(set) var lastNightMoon: LastNightMoon?

    /// The pass the arc is drawn from, for the map: while the moon is up the
    /// card shows this pass's rise and set ("↑ Rose"), so the map's lines
    /// must use them too (MAP.md §3.4). Not observed, like `pass`.
    var currentPass: MoonPass? { pass }

    /// The next moonrise while the moon is down, for Up now. Kept so the
    /// tick only looks it up again once it has passed.
    @ObservationIgnored private var nextRise: MoonEvent?

    /// The next moonrise for the guide row while the moon is down, kept like
    /// `nextRise` so the minute tick only looks it up again once it's a
    /// minute past.
    @ObservationIgnored private var guideNextRise: MoonEvent?

    /// Waits out the entrance's heading wait, then its settle.
    @ObservationIgnored private var entranceTask: Task<Void, Never>?

    /// The signed turn between the last two headings, kept across sensor
    /// sessions: the settle's direction (§12.4).
    @ObservationIgnored private var lastHeadingChange: Double?

    // MARK: - Init

    /// - Parameters:
    ///   - now: the clock the "Moon" target is computed for.
    ///   - sleep: the wait between "Moon" refreshes, and before the aha line
    ///     clears; injectable so tests can tick it by hand.
    ///   - entranceSleep: the entrance's heading wait and settle (§12.4),
    ///     apart from `sleep` so tests can drive the two separately.
    ///   - reducesMotion: the Reduce Motion setting: the entrance fades in
    ///     already aligned, with no settle.
    init(
        headingService: any HeadingService,
        moonService: any MoonService,
        onboardingStore: any OnboardingStore,
        now: @escaping () -> Date = Date.init,
        moonRefreshInterval: Duration = CompassViewModel.defaultMoonRefreshInterval,
        sleep: @escaping @Sendable (Duration) async throws -> Void = { try await Task.sleep(for: $0) },
        entranceSleep: @escaping @Sendable (Duration) async throws -> Void = { try await Task.sleep(for: $0) },
        reducesMotion: @escaping () -> Bool = { false }
    ) {
        self.headingService = headingService
        self.moonService = moonService
        self.onboardingStore = onboardingStore
        self.now = now
        self.moonRefreshInterval = moonRefreshInterval
        self.sleep = sleep
        self.entranceSleep = entranceSleep
        self.reducesMotion = reducesMotion
    }

    // MARK: - Derived state

    var heading: Double? { reading?.trueHeading }

    /// The guide row's words for `locationGuide` (§3.1).
    var guideRow: LocationOffGuideFormatter.Row {
        guideFormatter.row(for: locationGuide)
    }

    /// After Maybe later, the guide row stands in for the prompt (§3), until
    /// it's tapped.
    var showsLocationGuideRow: Bool {
        showsLocationOffPrompt && isLocationPromptDismissed && !isLocationPromptReopened
    }

    /// What the location-off slot draws (§2, §3): the held block while
    /// location comes on (§5.2), the live one while it's off, else `nil`.
    var locationOffBlock: LocationOffBlock? {
        if let locationOnHandover { return locationOnHandover.block }
        return visibility == .locationOff ? liveLocationOffBlock : nil
    }

    /// The block is held while the compass comes in: on screen, not
    /// interactive (§5.2).
    var isLocationOffBlockHeld: Bool { locationOnHandover != nil }

    private var liveLocationOffBlock: LocationOffBlock {
        LocationOffBlock(
            showsPrompt: showsLocationOffPrompt,
            isCollapsed: showsLocationGuideRow,
            ghost: ghostGeometry,
            row: guideRow,
            isRowActive: locationGuide.isActive
        )
    }

    /// The ring pulsing from the live Moon (COMPASS-1.1.md §5): while the
    /// moon is up (so today) and the Moon hasn't been locked yet this
    /// launch (LOADER.md §12.4.1).
    var showsMoonPulse: Bool {
        !hasLockedMoonThisLaunch && targets.contains { $0.kind == .moon }
    }

    /// The heading readout's opacity (LOADER.md §12.4.1): out while locked,
    /// so the lock pill shows alone, and while the entrance holds it.
    var readoutOpacity: Double {
        lockedKind == nil && !entrance.holdsReadout ? 1 : 0
    }

    var lockedTarget: CompassTarget? {
        guard let lockedKind else { return nil }
        return targets.first { $0.kind == lockedKind }
    }

    /// The pinned compass bar (COMPASS-1.1.md §9.6, DESIGN-1.1.md §4.1):
    /// with the compass shown (Here or Nearby) and its dial's centre below
    /// the fold. It hides once the centre is on screen, and with the dial
    /// scrolled off the top.
    var showsPinnedBar: Bool {
        visibility.showsCompass && !isLocationOffBlockHeld && isDialCentreBelowFold
    }

    /// The pinned bar's rule: the centre's y is past the fold's, both in
    /// the same space (the screen's, from the top).
    static func isBelowFold(dialCentreY: CGFloat, foldY: CGFloat) -> Bool {
        dialCentreY > foldY
    }

    /// "72° ENE", or `nil` with no true heading.
    var headingText: String? {
        heading.map(formatter.bearing(for:))
    }

    /// "Moonrise · 72° ENE, ±18°": the target's own bearing, not the
    /// heading's, then the heading's possible error, since a lock is allowed
    /// with up to 25° of it (`CompassAccuracy`).
    var lockText: String? {
        lockReadout?.string
    }

    /// `headingText` split for the readout (COMPASS-1.1.md §9.10): "72°"
    /// then "ENE".
    var headingReadout: CompassReadout? {
        heading.map { heading in
            let parts = formatter.bearingParts(for: heading)
            return CompassReadout(lead: parts.degrees, direction: parts.direction)
        }
    }

    /// `lockText` split for the pill: "Moonrise · 72°" then "ENE, ±18°".
    var lockReadout: CompassReadout? {
        lockedTarget.map { target in
            let parts = formatter.bearingParts(for: target.azimuth)
            return CompassReadout(
                lead: "\(Self.name(of: target.kind)) · \(parts.degrees)",
                direction: parts.direction,
                margin: reading?.accuracy.map(formatter.margin(for:))
            )
        }
    }

    /// The heading, then the bottom bar's note (COMPASS-1.1.md §9.4: the
    /// bar reads right after the readout, so its text is spoken here and
    /// the bar keeps only its button for VoiceOver). An untrustworthy
    /// number isn't read out. The aha line is announced as it appears
    /// instead.
    var headingAccessibilityLabel: String {
        let note = bottomNote.flatMap { $0.kind == .aha ? nil : $0.text }
        guard !isLowAccuracy, let heading else {
            // The low-accuracy note already starts "Compass accuracy is low."
            if bottomNote?.kind == .lowAccuracy, let note { return note }
            return [Self.lowAccuracyText, note].compactMap(\.self).joined(separator: ". ")
        }
        return ["Heading \(formatter.spokenBearing(for: heading))", note].compactMap(\.self).joined(separator: ". ")
    }

    /// Why accuracy is low (4.10), or `nil`: not low, no reading yet, or no
    /// compass at all (`.unavailable`), where neither the tip nor Settings
    /// would help.
    var lowAccuracyReason: LowAccuracyReason? {
        guard isLowAccuracy, let reading, reading != .unavailable else { return nil }
        return isPreciseLocationOff ? .preciseLocationOff : .interference
    }

    /// The bar fixed above the home indicator (COMPASS-1.1.md §9.4), only
    /// with the compass shown (Here or Nearby; location off and Far keep
    /// their note in place of the compass). One at a time, by priority:
    /// Precise off > low accuracy > Nearby > aha. Low accuracy needs a
    /// reading, so nothing flashes up before the first one; with no compass
    /// at all (`.unavailable`) it still shows, since the spec has one line
    /// for every reason. Not while the location-off block is still held
    /// (LOCATION-OFF-FLOW.md §5.2): it comes with the dial.
    var bottomNote: CompassBottomNote? {
        guard visibility.showsCompass, !isLocationOffBlockHeld else { return nil }
        // Sensors paused or starting: the last note, unless Precise has
        // been turned on meanwhile.
        if reading == nil, let held = heldBottomNote,
           held.kind != .preciseOff || isPreciseLocationOff {
            return held
        }
        return liveBottomNote
    }

    /// `bottomNote` from the current reading and context.
    private var liveBottomNote: CompassBottomNote? {
        if lowAccuracyReason == .preciseLocationOff, preciseConfirmation == nil {
            return CompassBottomNote(kind: .preciseOff, text: Self.preciseLocationOffText)
        }
        if isLowAccuracy, reading != nil {
            return CompassBottomNote(kind: .lowAccuracy, text: Self.lowAccuracyNote)
        }
        if let nearbyNote {
            return CompassBottomNote(kind: .nearby, text: nearbyNote)
        }
        if let preciseConfirmation {
            return CompassBottomNote(kind: .aha, text: preciseConfirmation)
        }
        return nil
    }

    /// "Moonset · 288° WNW": the lock label's format, without its margin.
    func targetText(for target: CompassTarget) -> String {
        "\(Self.name(of: target.kind)) · \(formatter.bearing(for: target.azimuth))"
    }

    /// The dial's VoiceOver label: "Targets: moonrise, 72 degrees
    /// east-northeast; Moon now, west, 275 degrees". There are no target rows
    /// (4.7), so this is how VoiceOver hears each bearing, including the live
    /// moon's, which the moon table doesn't have. `nil` with no targets.
    var targetsAccessibilityLabel: String? {
        guard !targets.isEmpty else { return nil }
        let parts = targets.map { target in
            switch target.kind {
            case .moonrise, .moonset:
                "\(Self.name(of: target.kind).lowercased()), \(formatter.spokenBearing(for: target.azimuth))"
            case .moon:
                moonNowText(for: target.azimuth)
            }
        }
        return "Targets: " + parts.joined(separator: "; ")
    }

    /// "Moon now, west, 275 degrees": "now" says it's where the moon is,
    /// not where it rises (the marker looked like a second moonrise on
    /// device), and the direction leads, as on the moon card.
    private func moonNowText(for azimuth: Double) -> String {
        "\(Self.moonNowName), \(formatter.spokenName(for: azimuth)), \(formatter.spokenDegrees(for: azimuth))"
    }

    /// "Pointing at moonrise, 72 degrees east-northeast, give or take 18
    /// degrees".
    var lockAccessibilityLabel: String? {
        guard let lockedTarget else { return nil }
        let name = Self.name(of: lockedTarget.kind).lowercased()
        let margin = reading?.accuracy.map { ", \(formatter.spokenMargin(for: $0))" } ?? ""
        return "Pointing at \(name), \(formatter.spokenBearing(for: lockedTarget.azimuth))\(margin)"
    }

    /// Display name, also the first word of the lock copy.
    static func name(of kind: CompassTarget.Kind) -> String {
        switch kind {
        case .moonrise: "Moonrise"
        case .moonset: "Moonset"
        case .moon: "Moon"
        }
    }

    // MARK: - Inputs

    /// The place, day or permission changed. Rebuilds the targets, so a day
    /// that becomes today gets its "Moon" target straight away.
    func update(_ context: CompassContext) {
        let wasPreciseLocationOff = isPreciseLocationOff
        // Before granting clears the prompt's state (§5.2).
        let previousBlock = locationOffBlock
        let previousGeneration = entrance.generation
        // §12.4: a new place is a genuine compass entrance. A date-only
        // update changes the rise/set/moon markers in place; replaying the
        // settle there makes a steady, already-loaded compass twitch.
        let reloads = context.place != self.context.place
        // A step to another day eases; a new day's first marks don't.
        let stepsDay = !reloads && context.moonDay != nil && self.context.moonDay != nil
            && context.moonDay != self.context.moonDay
        let previousMarks = CompassMarks(targets: targets, arc: arc, moonGlyph: moonGlyph)
        let showedCompass = visibility.showsCompass
        self.context = context
        let glyph = context.moonDay.map {
            PhaseGlyphGeometry(illumination: $0.illumination, phaseAngle: $0.phaseAngle)
        }
        if glyph != moonGlyph { moonGlyph = glyph }
        isPreciseLocationOff = context.isPreciseLocationOff
        hasDetectedPlace = context.detectedPlace != nil
        visibility = Self.visibility(for: context)
        showsLocationOffPrompt = Self.showsLocationOffPrompt(for: context)
        // Granted: a later revoke shows the prompt once more (§4).
        if context.authState.isAuthorized, onboardingStore.locationPromptDismissed {
            onboardingStore.locationPromptDismissed = false
        }
        let dismissed = onboardingStore.locationPromptDismissed
        if dismissed != isLocationPromptDismissed { isLocationPromptDismissed = dismissed }
        // Foreground isn't required: coming back from Settings, the context
        // arrives before the scene counts as active again.
        if wasPreciseLocationOff, !isPreciseLocationOff, visibility.showsCompass, isOnScreen {
            showPreciseConfirmation()
        }
        nearbyNote = nil
        farMessage = nil
        if let place = context.place {
            switch visibility {
            case .nearby:
                if let detected = context.detectedPlace {
                    nearbyNote = Self.nearbyText(detected: detected.nameWithRegion, selected: place.nameWithRegion)
                }
            case .far:
                farMessage = Self.farText(selected: place.nameWithRegion)
            case .hidden, .locationOff, .here:
                break
            }
        }
        if reloads { todayFootnote = nil }
        rebuildTargets()
        if stepsDay, showedCompass, visibility.showsCompass {
            dayEaseCount += 1
            dayEase = CompassDayEase(generation: dayEaseCount, from: previousMarks)
        } else if reloads, dayEase != nil {
            dayEase = nil
        }
        let wasSensing = isSensing
        updateSensors()
        // Starting the sensors begins its own entrance.
        if reloads, wasSensing, isSensing {
            beginEntrance()
        }
        updateLocationOnHandover(from: previousBlock, afterGeneration: previousGeneration)
    }

    /// Maybe later (§2): the guide row in place of the prompt, kept across
    /// launches. Not while the block is held on its way out (§5.2).
    func dismissLocationPrompt() {
        guard !isLocationOffBlockHeld else { return }
        onboardingStore.locationPromptDismissed = true
        isLocationPromptDismissed = true
        isLocationPromptReopened = false
    }

    /// The guide row was tapped (§3.3): the prompt again, for this launch.
    func reopenLocationPrompt() {
        guard !isLocationOffBlockHeld else { return }
        isLocationPromptReopened = true
    }

    // MARK: - Location on hand-over (LOCATION-OFF-FLOW.md §5.2)

    /// Location came on with the block showing: hold it until a newer
    /// entrance than `afterGeneration` is past waiting. Anything but the
    /// compass (off again, Far, hidden) ends the hold: off again shows the
    /// live block in its place.
    private func updateLocationOnHandover(from previousBlock: LocationOffBlock?, afterGeneration: Int) {
        guard visibility.showsCompass else {
            if locationOnHandover != nil { locationOnHandover = nil }
            return
        }
        guard locationOnHandover == nil, let previousBlock else { return }
        locationOnHandover = LocationOffSwap(block: previousBlock, afterGeneration: afterGeneration)
        finishLocationOnHandoverIfReady()
    }

    /// The dial is coming in: the block goes, in the same crossfade.
    private func finishLocationOnHandoverIfReady() {
        guard let locationOnHandover, locationOnHandover.isReady(for: entrance) else { return }
        self.locationOnHandover = nil
        locationOnCount += 1
    }

    /// The compass scrolled into or out of view, or was inserted or removed.
    func setOnScreen(_ onScreen: Bool) {
        isOnScreen = onScreen
        updateSensors()
    }

    /// The map sheet opened or closed: pause the sensors while it runs its
    /// own heading session, and resume after.
    func setCoveredByMap(_ covered: Bool) {
        guard covered != isCoveredByMap else { return }
        isCoveredByMap = covered
        updateSensors()
    }

    /// Where the dial's centre is against the fold (COMPASS-1.1.md §9.6).
    /// The pinned bar shows the live heading, so the sensors run while it's
    /// up, even with all of the compass below the fold (AX sizes).
    func setDialCentreBelowFold(_ below: Bool) {
        guard below != isDialCentreBelowFold else { return }
        isDialCentreBelowFold = below
        updateSensors()
    }

    /// Back in the foreground: the moon may have risen or set meanwhile, so
    /// recompute now rather than at the next tick (COMPASS.md §1).
    func sceneDidBecomeActive() {
        isInForeground = true
        rebuildTargets()
        updateSensors()
    }

    func sceneDidEnterBackground() {
        isInForeground = false
        updateSensors()
    }

    // MARK: - Aha line (4.12)

    /// Shows the aha line, then clears it. No haptic of its own: the first
    /// lock's tap is the payoff.
    private func showPreciseConfirmation() {
        preciseConfirmation = Self.preciseConfirmationText
        preciseConfirmationTask?.cancel()
        let sleep = sleep
        preciseConfirmationTask = Task { [weak self] in
            do {
                try await sleep(Self.preciseConfirmationDuration)
            } catch {
                return
            }
            guard !Task.isCancelled else { return }
            self?.preciseConfirmation = nil
        }
    }

    // MARK: - Visibility (COMPASS.md §2)

    /// Near where you're standing: a searched city can't prove you're in
    /// it, so it's measured against the detected location.
    static func visibility(for context: CompassContext) -> Visibility {
        guard let place = context.place else { return .hidden }
        guard context.authState.isAuthorized else { return .locationOff }
        if place.isCurrentLocation { return .here }
        guard let detected = context.detectedPlace else { return .hidden }
        if place.isSameCity(as: detected) { return .here }
        return place.distanceMeters(to: detected) <= nearbyRadiusMeters ? .nearby : .far
    }

    /// The prompt applies wherever the location-off note would, except when
    /// the user can't change it (`.restricted`). Assumption from the handoff,
    /// to confirm with design.
    static func showsLocationOffPrompt(for context: CompassContext) -> Bool {
        visibility(for: context) == .locationOff && context.authState != .restricted
    }

    // MARK: - Targets

    private func rebuildTargets() {
        let moment = now()
        if context.isToday, let place = context.place {
            var calendar = Calendar(identifier: .gregorian)
            calendar.timeZone = place.timeZone
            let day = calendar.startOfDay(for: moment)
            if guidanceCachePlace != place || guidanceCacheDay != day {
                guidanceCachePlace = place
                guidanceCacheDay = day
                guidancePhase = moonService.exactPrincipalPhase(on: moment, in: place.timeZone)
                guidanceNextSet = context.moonDay?.set == nil
                    ? calendar.date(byAdding: .day, value: 1, to: moment)
                        .flatMap { moonService.moonDay(for: place, on: $0).set }
                    : nil
            }
        } else {
            guidanceCachePlace = nil
            guidanceCacheDay = nil
            guidancePhase = nil
            guidanceNextSet = nil
        }
        let moonPosition = liveMoonPosition(at: moment)
        let moon = moonPosition.map { CompassTarget(kind: .moon, azimuth: $0.azimuth) }
        var rebuilt: [CompassTarget] = []
        if visibility.showsCompass, let moonDay = context.moonDay {
            if let rise = moonDay.rise {
                rebuilt.append(CompassTarget(
                    kind: .moonrise,
                    azimuth: rise.azimuth,
                    hasPassed: hasMoonrisePassed(isMoonUp: moon != nil, at: moment)
                ))
            }
            if let set = context.tripSet ?? moonDay.set {
                rebuilt.append(CompassTarget(kind: .moonset, azimuth: set.azimuth))
            }
        }
        if let moon {
            rebuilt.append(moon)
        }
        updatePasses(isMoonUp: moon != nil, at: moment)
        nextRise = nil
        updateArc(moon: moon, at: moment)
        updateUpNow(position: moonPosition, at: moment)
        setTargets(rebuilt)
        updateGhost(at: moment)
    }

    /// The moon is up from the selected day's moonrise. Not just "up": in the
    /// morning the moon can still be up from last night, with today's
    /// moonrise ahead and still worth pointing at.
    private func hasMoonrisePassed(isMoonUp: Bool, at moment: Date) -> Bool {
        guard isMoonUp, let rise = context.moonDay?.rise else { return false }
        return rise.date <= moment
    }

    /// A tick: only the moon moves, so only its target is recomputed (and
    /// whether the moonrise has passed, which changes as it rises). This
    /// is also where it appears or disappears as the moon rises or sets on
    /// screen, and the arc switches between the live pass and the next one.
    private func refreshMoonTarget() {
        let moment = now()
        let wasMoonUp = targets.contains { $0.kind == .moon }
        var refreshed = targets.filter { $0.kind != .moon }
        let moonPosition = liveMoonPosition(at: moment)
        let moon = moonPosition.map { CompassTarget(kind: .moon, azimuth: $0.azimuth) }
        if let index = refreshed.firstIndex(where: { $0.kind == .moonrise }) {
            refreshed[index].hasPassed = hasMoonrisePassed(isMoonUp: moon != nil, at: moment)
        }
        if let moon {
            refreshed.append(moon)
        }
        if (moon != nil) != wasMoonUp {
            updatePasses(isMoonUp: moon != nil, at: moment)
        }
        updateArc(moon: moon, at: moment)
        updateUpNow(position: moonPosition, at: moment)
        setTargets(refreshed)
    }

    /// Only while it's up (COMPASS.md §1, §3): on today, whichever day it
    /// rose on (Tessa keeps the dial's Now dot for last night's moon for
    /// now, DAY-TRIP.md §4b); on yesterday, only while yesterday's own trip
    /// is up, so its card can run live.
    private func liveMoonPosition(at moment: Date) -> MoonPosition? {
        guard visibility.showsCompass, context.isToday || context.isYesterday,
              let place = context.place else { return nil }
        let position = moonService.moonPosition(for: place, at: moment)
        guard position.isUp else { return nil }
        if context.isYesterday {
            guard let live = moonService.moonPass(for: place, containing: moment),
                  rose(live, onDayBefore: moment, in: place.timeZone) else { return nil }
        }
        return position
    }

    // MARK: - Whose trip (PRODUCT FR6)

    /// The pass rose on today's date, so it's today's own trip.
    private func roseToday(_ pass: MoonPass, at moment: Date, in timeZone: TimeZone) -> Bool {
        pass.rise.date >= Self.startOfDay(for: moment, in: timeZone)
    }

    /// The pass rose on the day before `moment`'s.
    private func rose(_ pass: MoonPass, onDayBefore moment: Date, in timeZone: TimeZone) -> Bool {
        let today = Self.startOfDay(for: moment, in: timeZone)
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        guard let yesterday = calendar.date(byAdding: .day, value: -1, to: today) else { return false }
        return pass.rise.date >= yesterday && pass.rise.date < today
    }

    private static func startOfDay(for moment: Date, in timeZone: TimeZone) -> Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        return calendar.startOfDay(for: moment)
    }

    // MARK: - Arc (DESIGN-1.1.md §3.3a)

    /// The live pass, and the arc's: the live pass when it's the selected
    /// day's own trip, else (moon down, or last night's moon on today) the
    /// pass that starts at the selected day's moonrise.
    private func updatePasses(isMoonUp: Bool, at moment: Date) {
        guard visibility.showsCompass, let place = context.place else {
            livePass = nil
            pass = nil
            return
        }
        livePass = isMoonUp ? moonService.moonPass(for: place, containing: moment) : nil
        if let livePass, !(context.isToday && !roseToday(livePass, at: moment, in: place.timeZone)) {
            pass = livePass
        } else {
            pass = passToDraw(isMoonUp: false, at: moment)
        }
    }

    /// Moon up (so today): the pass under way, whose rise may be yesterday
    /// and set tomorrow. Otherwise the pass that starts at the selected
    /// day's moonrise; none without one.
    private func passToDraw(isMoonUp: Bool, at moment: Date) -> MoonPass? {
        guard visibility.showsCompass, let place = context.place else { return nil }
        if isMoonUp {
            return moonService.moonPass(for: place, containing: moment)
        }
        guard let rise = context.moonDay?.rise else { return nil }
        return moonService.moonPass(
            for: place,
            containing: rise.date.addingTimeInterval(Self.passLookupDelayAfterRise)
        )
    }

    private func updateArc(moon: CompassTarget?, at moment: Date) {
        var newArc: CompassArc?
        if let pass, let start = pass.path.first, let end = pass.path.last {
            newArc = CompassArc(
                startAzimuth: start,
                endAzimuth: end,
                // Last night's moon isn't on today's arc.
                moonAzimuth: pass == livePass ? moon.map { pass.pathAzimuth(for: $0.azimuth, at: moment) } : nil
            )
        }
        if newArc != arc { arc = newArc }
    }

    // MARK: - Ghost (LOCATION-OFF-FLOW.md §2)

    /// The prompt's plain ring and the guide row's state, from one moon
    /// position. The ring: the selected day's rise and set (only the ones it
    /// has; an arc only with both) and the live moon if it's today and up.
    /// The row: today only. Refreshed with the targets, on the minute tick
    /// that also keeps the card's guidance current while the sensors are off.
    private func updateGhost(at moment: Date) {
        var rise: Double?
        var set: Double?
        var moonAzimuth: Double?
        var crossesSouth = true
        var guide = LocationOffGuide.waiting
        if showsLocationOffPrompt, let place = context.place, let moonDay = context.moonDay {
            crossesSouth = CompassGhostGeometry.crossesSouth(latitude: place.latitude)
            rise = moonDay.rise?.azimuth
            set = (context.tripSet ?? moonDay.set)?.azimuth
            if context.isToday {
                let position = moonService.moonPosition(for: place, at: moment)
                if position.isUp {
                    moonAzimuth = position.azimuth
                    guideNextRise = nil
                }
                guide = locationGuide(isMoonUp: position.isUp, place: place, at: moment)
            } else {
                guideNextRise = nil
            }
        } else {
            guideNextRise = nil
        }
        let geometry = CompassGhostGeometry(rise: rise, set: set, moonAzimuth: moonAzimuth, crossesSouth: crossesSouth)
        if geometry != ghostGeometry { ghostGeometry = geometry }
        if guide != locationGuide { locationGuide = guide }
    }

    /// Today's guide state. Up: this pass's rise, as Up now's
    /// `UpNow.Pass.riseTime` shows it. Down: the next rise, looked up again
    /// only once it's a minute past (the moon may read down for a moment
    /// at its rise, which `LocationOffGuide` counts as rising).
    private func locationGuide(isMoonUp: Bool, place: Place, at moment: Date) -> LocationOffGuide {
        var passRise: Date?
        if isMoonUp {
            passRise = moonService.moonPass(for: place, containing: moment)?.rise.date
        } else if guideNextRise.map({ moment > $0.date.addingTimeInterval(Self.passLookupDelayAfterRise) }) ?? true {
            guideNextRise = moonService.nextMoonrise(for: place, after: moment)
        }
        return LocationOffGuide.state(
            now: moment,
            isToday: true,
            isMoonUp: isMoonUp,
            passRise: passRise,
            nextRise: isMoonUp ? nil : guideNextRise?.date
        )
    }

    // MARK: - Up now (COMPASS-1.1.md §3)

    /// Where the live Moon target can exist: today, with the compass shown.
    /// Moon up: its bearing and the pass behind the arc. Down: the next
    /// rise, looked up again only once it's a minute past (the moon may
    /// read down for a moment at its rise, like the pass lookup).
    private func updateUpNow(position: MoonPosition?, at moment: Date) {
        var newUpNow: UpNow?
        var newLastNight: LastNightMoon?
        if visibility.showsCompass, context.isToday || context.isYesterday, let place = context.place {
            var lastNightPass: MoonPass?
            if context.isToday, position != nil, let livePass,
               !roseToday(livePass, at: moment, in: place.timeZone) {
                lastNightPass = livePass
            }
            if let position, lastNightPass == nil {
                nextRise = nil
                newUpNow = upNowFormatter.up(
                    azimuth: position.azimuth,
                    altitude: position.altitude,
                    pass: pass,
                    at: moment,
                    in: place.timeZone
                )
            } else if context.isToday {
                // Moon down, or last night's moon still up: Up now is about
                // today's own trip (DAY-TRIP.md §4).
                if let lastNightPass {
                    newLastNight = upNowFormatter.lastNight(set: lastNightPass.set, in: place.timeZone)
                }
                if nextRise.map({ moment > $0.date.addingTimeInterval(Self.passLookupDelayAfterRise) }) ?? true {
                    nextRise = moonService.nextMoonrise(for: place, after: moment)
                }
                newUpNow = upNowFormatter.down(
                    nextRise: nextRise?.date,
                    lastNightsMoonIsUp: lastNightPass != nil,
                    at: moment,
                    in: place.timeZone
                )
            } else {
                nextRise = nil
            }
        } else {
            nextRise = nil
        }
        if newUpNow != upNow { upNow = newUpNow }
        if newLastNight != lastNightMoon { lastNightMoon = newLastNight }
        if context.isToday, let place = context.place, let day = context.moonDay {
            let actual = position ?? moonService.moonPosition(for: place, at: moment)
            let activePass = actual.isUp ? (pass ?? moonService.moonPass(for: place, containing: moment)) : nil
            let rise = actual.isUp ? nil : (nextRise ?? moonService.nextMoonrise(for: place, after: moment))
            guidance = moonVoice.message(day: day, position: actual, pass: activePass,
                nextRise: rise, nextSet: guidanceNextSet, exactPhase: guidancePhase, at: moment)
        } else if context.isYesterday, newUpNow?.isUp == true, let livePass, let place = context.place {
            // Yesterday's card, live: its own moon, still up.
            guidance = upNowFormatter.lastNight(set: livePass.set, in: place.timeZone).lineText
        } else { guidance = nil }
        if context.isToday {
            let footnote = lastNightMoon.map { TodayFootnote(text: $0.lineText, isLive: true) }
                ?? guidance.map { TodayFootnote(text: $0, isLive: false) }
            if footnote != todayFootnote { todayFootnote = footnote }
        }
    }

    private func setTargets(_ newTargets: [CompassTarget]) {
        if newTargets != targets { targets = newTargets }
        updateLock()
    }

    // MARK: - Lock

    private func updateLock() {
        let next = CompassLock.next(
            locked: lockedKind,
            heading: reading?.trueHeading,
            isLowAccuracy: isLowAccuracy,
            targets: targets
        )
        guard next != lockedKind else { return }
        if next != nil {
            lockAcquisitionCount += 1
        }
        if next == .moon, !hasLockedMoonThisLaunch { hasLockedMoonThisLaunch = true }
        lockedKind = next
    }

    private func apply(_ newReading: HeadingReading) {
        if let previous = reading?.trueHeading, let next = newReading.trueHeading {
            let change = CompassEntrance.shortestTurn(from: previous, to: next)
            if change != 0 { lastHeadingChange = change }
        }
        reading = newReading
        if heldBottomNote != nil { heldBottomNote = nil }
        let low = CompassAccuracy.isLow(after: newReading, wasLow: isLowAccuracy)
        if low != isLowAccuracy { isLowAccuracy = low }
        updateLock()
        if let heading = newReading.trueHeading {
            switch entrance.phase {
            case .waitingForHeading:
                settle(by: CompassEntrance.settleOffset(lastHeadingChange: lastHeadingChange))
            case .noHeading:
                settle(by: CompassEntrance.turnOffset(fromNorthUpTo: heading))
            case .settling, .settled:
                break
            }
        }
    }

    // MARK: - Entrance (LOADER.md §12.4)

    /// A reload: with a heading already in hand (a place change while
    /// sensing), straight to the settle; otherwise wait for one, up
    /// to `CompassEntrance.headingWait`.
    private func beginEntrance() {
        entranceTask?.cancel()
        let generation = entrance.generation + 1
        if heading != nil {
            settle(by: CompassEntrance.settleOffset(lastHeadingChange: lastHeadingChange), generation: generation)
            return
        }
        entrance = CompassEntrance(generation: generation, phase: .waitingForHeading, startOffset: 0)
        let entranceSleep = entranceSleep
        entranceTask = Task { [weak self] in
            do {
                try await entranceSleep(CompassEntrance.headingWait)
            } catch {
                return
            }
            guard !Task.isCancelled, let self,
                  entrance.generation == generation, entrance.phase == .waitingForHeading else { return }
            entrance = CompassEntrance(generation: generation, phase: .noHeading, startOffset: 0)
        }
    }

    /// Into the heading from `offset` off it, then live. Reduce Motion:
    /// live at once, already aligned.
    private func settle(by offset: Double, generation: Int? = nil) {
        entranceTask?.cancel()
        let generation = generation ?? entrance.generation
        guard !reducesMotion() else {
            entrance = CompassEntrance(generation: generation, phase: .settled, startOffset: 0)
            return
        }
        entrance = CompassEntrance(generation: generation, phase: .settling, startOffset: offset)
        let entranceSleep = entranceSleep
        entranceTask = Task { [weak self] in
            do {
                try await entranceSleep(CompassEntrance.settleDuration)
            } catch {
                return
            }
            guard !Task.isCancelled, let self,
                  entrance.generation == generation, entrance.phase == .settling else { return }
            entrance = CompassEntrance(generation: generation, phase: .settled, startOffset: 0)
        }
    }

    // MARK: - Sensors (COMPASS.md §1 Sensor lifecycle)

    private var shouldSense: Bool {
        visibility.showsCompass && (isOnScreen || showsPinnedBar) && isInForeground && !isCoveredByMap
    }

    private func updateSensors() {
        // Guidance needs a clock even for searched cities with no compass;
        // it must not start heading/location sensors just to refresh text.
        if context.isToday || context.isYesterday, context.place != nil, isInForeground, !shouldSense {
            if guidanceRefreshTask == nil {
                guidanceRefreshTask = Task { [weak self] in
                    while !Task.isCancelled {
                        do { try await Task.sleep(for: .seconds(60)) } catch { return }
                        guard let self else { return }
                        self.rebuildTargets()
                    }
                }
            }
        } else {
            guidanceRefreshTask?.cancel()
            guidanceRefreshTask = nil
        }
        if shouldSense {
            startSensorsIfNeeded()
        } else {
            stopSensors()
        }
    }

    private func startSensorsIfNeeded() {
        guard headingTask == nil else { return }

        let stream = headingService.start()
        isSensing = true
        // A new session has no heading yet: launch, foreground, back on
        // screen, a late location, or the compass coming back after a place
        // replacement or a failure screen (§12.4).
        beginEntrance()
        headingTask = Task { [weak self] in
            for await reading in stream {
                self?.apply(reading)
            }
        }

        let interval = moonRefreshInterval
        let sleep = sleep
        moonRefreshTask = Task { [weak self] in
            while !Task.isCancelled {
                do {
                    try await sleep(interval)
                } catch {
                    return
                }
                guard !Task.isCancelled else { return }
                self?.refreshMoonTarget()
            }
        }
    }

    /// Clears the reading and lock too: a stale heading mustn't be shown or
    /// hold a lock after the sensors are off.
    private func stopSensors() {
        guard headingTask != nil else { return }

        headingService.stop()
        headingTask?.cancel()
        headingTask = nil
        isSensing = false
        moonRefreshTask?.cancel()
        moonRefreshTask = nil
        // The next start begins a new entrance.
        entranceTask?.cancel()
        entranceTask = nil

        // The aha line is a moment, not a state, so it isn't kept.
        heldBottomNote = liveBottomNote.flatMap { $0.kind == .aha ? nil : $0 }
        reading = nil
        isLowAccuracy = true
        lockedKind = nil
    }
}
