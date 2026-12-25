# Static title and card between days (2026-12-25)

Done: the title keeps one size for every date of the year, and the card one height, so nothing below it moves.

Next (Tessa): try it on the phone. Open: the title still changes size once across New Year (dates gain a year); today's
directions sit about 3 pt higher than other days'.

Blocked: nothing.

---

# Compass eases between days (2026-12-25)

Done: on a day change Rise, Set and the arc ease to their new bearings (0.5 s), "Now" fades; text swaps at once as before.
Tests added, filmed in the simulator. Board 16 in Claude Design matches.

Next (Tessa): try it on the phone, also with Reduce Motion on.

Blocked: nothing. Known: SentenceTokenTests fail on the iOS 27.2 simulator without this change too.

---

# Last night's moon: built and tested on the Mac (2026-12-24)

Done: merged `claude/relaxed-johnson-azxkl1`; it compiles and all 1,078 tests pass. Updated tests that expected last
night's moon in today's columns. Fixed "Set for today" above the LIVE line on a no-moonrise day. Checked the dialog,
LIVE line and last night's card in the simulator (`-screenState lastNight`).

Next (Tessa): on the phone after midnight, watch the slide; try Reduce Motion.

Blocked: nothing. Known: on SE-width phones the compass can still shift by up to a line on a few days (DAY-TRIP.md §4e).

---

# Card: one-line labels and a slide to last night's card (2026-12-25)

Done: merged `claude/youthful-darwin-8q98xy` (the build on Tessa's phone) into this branch. "↓ Sets Fri" and "↑ Rose"
replace the two labels that wrapped. The dialog's button and the LIVE line slide today's card out to the right and last
night's in from the left; both cards are the same height, so the compass doesn't jump (DAY-TRIP.md §4d).

Blocked: not built or tested (Linux cloud session, no Xcode), like the two compass changes below.

Next (Tessa): full suite in Xcode; check the slide on the phone after midnight, and with Reduce Motion on.

---

# Compass: the lock shows its possible error (2026-12-25)

Done: the lock text ends with the reported heading error ("Moon · 71° ENE, ±18°"), spoken too. Docs updated.

Blocked: not built or tested (Linux cloud session, no Xcode), same as the passed-moonrise change below.

Next (Tessa): full suite in Xcode; check the longer pill and pinned bar on an SE and at AX sizes; compare the locked
reading with Apple's Compass (Use True North on) while pointing at the moon.

---

# Compass: a passed moonrise doesn't lock (2026-12-23)

Done: once the moon is up from today's moonrise, Moonrise never locks and its dot dims to 30%. Docs updated.

Blocked: not built or tested (Linux cloud session, no Xcode). 5 new tests and 3 edited ones haven't run.

Next (Tessa): run the full suite in Xcode; check the dimmed dot on the phone; point the phone at the moon and compare
the heading with Up now. If they differ by more than 5-10 degrees, look at the lock's accuracy threshold.

# After midnight: built (2026-12-23)

## Done
- After midnight (DAY-TRIP.md §4b, §4c), not yet compiled (cloud session, no Xcode):
  - Today's card keeps today's own trip; last night's moon shows as a LIVE line in place of the footnote.
  - Once-a-day centred dialog "Last night's moon is still up." (See last night's card / Not now).
  - Yesterday's card runs live: "↑ Rose yesterday", Up now, its own set, live footnote.
  - Dimmed rise only while the moon is up; past days not dimmed. Compass keeps its Now dot.
  - Tests: moonbeam-appTests/LastNightMoonTests.swift.

## Next
- Tessa: pull, build, ⌘U (LastNightMoonTests, LocationViewModelCompassTests, UpNowFormatterTests,
  MoonCardEdgeCaseTests), check on the phone after midnight.

## Blocked
- Nothing; can't build here.

# Set labels: tomorrow only on today (2026-12-22)

Tessa's build of 4d3d62f: the trip's set is right, but Dec 23/24 cards both said "Sets tomorrow" and today's live
card said only "Sets". Fixed (not built here): `MoonTableViewModel(isToday:)` from `LocationViewModel.isOnToday`;
`MoonTableFormatter.laterDaySet` gives "↓ Sets tomorrow" (today) or "↓ Sets Thu" (other days); `UpNow.Pass.setContext`
makes the live column "↓ Sets tomorrow". Tests: `MoonTableTripTests` (today / weekday), `UpNowFormatterTests`
(evening pass setting after midnight). Docs: PRODUCT FR6, DAY-TRIP, DECISIONS, STATUS.

---

# Day-card edge cases 1–2 of 3 (2026-12-12)

From Tessa's other chat (Irvine testing). Not built here (no Xcode).
Done: (1) Up now "Back late tonight" only before 5 AM, else "Rises tomorrow, 9:41 AM"; footnote doesn't repeat the
next rise; no "No moonrise/moonset today". (2) Set column = first set after the day's rise, "↓ Sets tomorrow" when
next day, on all cards; compass moonset target follows (`CompassContext.tripSet`); header names a principal phase on
the day ("Full Moon · 99% lit").
Tests: new `MoonTableTripTests`; updated `UpNowFormatterTests`, `MoonVoiceTests`, `MoonCardEdgeCaseTests`,
`MoonTableViewModelTests`, `LocationViewModelCompassTests`.
Next: issue 3 (today shows last night's trip), plan and decisions in docs/DAY-TRIP.md §4. Stopped here per the
report-and-stop rule.

---

# TestFlight 1.1 (12) (2026-11-26)

Tessa: 1.0 is live in the App Store, so the map is 1.1. `MARKETING_VERSION` 1.0 → 1.1 (app target, Debug + Release;
test target unchanged); build stays 12. TESTFLIGHT-BUILD-12.md updated (version, App Store Connect steps, What's New
draft), PRODUCT and DECISIONS updated. Still on the Mac: tests, archive, upload.

---

# TestFlight 1.0 (12) prep (2026-11-25)

Tessa: the map looks good; push and prep TestFlight. All map commits were already pushed (`e1a782a`).
Done: `CURRENT_PROJECT_VERSION` 11 → 12 (app target, Debug + Release; tests target untouched), `docs/TESTFLIGHT-BUILD-12.md`
(scope, Mac checklist, What to Test text), PRODUCT feature row marked built.
Blocked here (no Xcode): test suites, Release build, archive, upload. Checklist is in the build doc.

---

# Step 6.1i: Follow me default, 3D entry (2026-11-25)

Tessa: button column placement is better; Follow me isn't on by default; in 3D the binoculars aren't obvious.
Done (not built): far-from-place check ignores cameras over 20 km from the ground (MapKit's opening view); 3D goes
straight to look along; 3D overview shows "Tap the binoculars to look along the … line". Tests for both.
If Follow me still isn't on at open: next suspect is MapKit swapping the `.userLocation` position for its fallback.

---

# Step 6.1h: map buttons off the top bar (2026-11-25)

Tessa's screenshots: 3D and look-along work (note reads ~300 ft up); the top bar's buttons overlap the style switch.
Done (not built): the bar holds the Satellite/Explore/3D switch and Done; Follow me, turn-with-phone and look-along are
a column of round buttons at the map's top-left, amber when on (shared inline button style).

---

# Step 6.1g: 3D freeze fix (2026-11-25)

Tessa: 6.1f worked, then froze in 3D and couldn't come out.
Likely: per-reading and per-frame redraws of the whole sheet plus camera re-sets mid-gesture, heavy with realistic
terrain. Fixed (not built, not reproduced): whole-degree heading publishing, unobserved camera tracker, turning only
after 300 ms still, 3° steps, no animation, skip when already facing. Tests: 3° steps, heading throttle.

If it still freezes: note what was on (3D, binoculars, turning, Follow me) and whether the toolbar still responds.

---

# Step 6.1f: turn and lock at any spot (2026-11-25)

Tessa: wants to drag the pin or tap a spot, then turn and lock as at her own location.
Done (not built, no Xcode): `MoonMapViewModel` takes the `HeadingService` and runs its own session while the sheet is
open; the compass pauses (`setCoveredByMap`) and resumes on dismiss. Lock and turn hints use the phone's heading with
the compass's accuracy rule. Away from your location the view turns the camera in 2° steps. Tap to stand (`MapReader`);
tap while looking along re-aims. Toolbar toggle for turning; Follow me turns it on.
Tests: readings drive the lock, low accuracy, turning toggle and default, camera turning steps, following vs spot,
drag keeps turning, tap to stand, look-along pauses turning.

Check on the phone: drag or tap somewhere, turn, lock; does turning fight the drag; does the compass come back
normally after Done (its entrance may replay).

---

# Step 6.3b: look along, drag to move (2026-11-25)

Tessa: 6.2–6.3 work, but the view is high up; she liked dragging the pin to a new spot.
Done (not built, no Xcode): in look-along the pin is the ground under the camera's eye, so dragging moves where you
stand and the lines follow; camera 250 m (was 600) so MapKit allows more tilt; legend note with the real eye height.
Tests: pin from the camera's eye, eye height, the note in en_US feet.

Check on the phone: how low it gets now (the note says), and whether dragging feels like moving the pin.

Next: Tessa's verdict. Parked: moon's path at any time; true eye level (Look Around/AR); Xcode agent handoff.

---

# Steps 6.2–6.3: 3D and look along the line (2026-11-24)

Tessa confirmed 6.1d–e works on the phone (follow default, lock and haptic, turn hints, tags, switch).

Done (two commits, not built here, no Xcode):
- 6.2: 3D in the style switch (`.hybrid(elevation: .realistic)`), tilt to 60° when switching (not while following),
  `MapPitchToggle`.
- 6.3: in 3D, a binoculars button: camera behind the pin facing the selected line, 600 m / 80°; pin frozen and drawn
  as an annotation; re-aims on Moonrise/Moonset; ends on the button, Follow me or leaving 3D.
- Tests: styles, look-along camera maths, pin frozen, stop, leaving 3D.

Try in order on the phone: (1) 3D, in Irvine and somewhere hilly or with tall buildings; (2) the binoculars. Note how
low the view gets and whether it helps judge obstructions.

Next: Tessa's verdict on 3D and look along. Parked: moon's path at any time; Xcode agent handoff (Tessa: later).

---

# Step 6.1d–e: builds on the phone (2026-11-24)

Tessa: "it works" after `3484515` (annotationTitles on the Annotation) and `024b418` (`lineTag` rename). Not yet
run: `MoonMapViewModelTests`, `LocationViewModelMapTests`, `BearingLineTests`, full suite. Waiting on Tessa's notes on
the lock, haptic, tags and Follow me default. Next: 6.2 (3D).

---

# Step 6.1d–e: map feedback (2026-11-24)

From Tessa's phone test of 6.1c (build OK, pin and lines correct):
- Done: Follow me on by default (returns to the place once if you're over 50 km away); Moonrise/Moonset switch in
  the legend (cells side by side, tap to select; line tags also select); "Moonrise 58°" tags on the lines near the
  pin; lock while turning with the compass's ±5°/±8° rules, heavy haptic, line and tag amber; "Turn 23° right" /
  "Facing it" in the legend. Selected line is now cream and the other faint, so amber only means locked.
- Tests: `MoonMapViewModelTests` (selection, tags, follow default and far-away return, lock, turn hints),
  `BearingLineTests` (distance), `LocationViewModelMapTests` (renamed `selected`).

**Not built or tested here** (no Xcode). On the Mac: pull, ⇧⌘K, ⌘R to the phone; run the three map suites.

Watch on the phone: the haptic and amber on lock; whether the tags sit well at different zooms; whether a lock can
flicker when MapKit smooths its heading.

Next: 6.2 (3D in the style switch). Parked: the moon's path at any time (MAP.md §8).

---

# Step 6.1b–c: map sheet (2026-11-24)

Done (two commits): `MoonMapViewModel` + tests (6.1b); `MoonMapView`, rise/set cell taps, `presentMap(_:)`, the sheet
in `LocationScreen`, `MoonTableViewModel.shownRise/shownSet`, `CompassViewModel.currentPass`, and
`LocationViewModelMapTests` (6.1c). MAP.md, ARCHITECTURE.md, DECISIONS.md and STATUS.md updated.

**Not built or tested here** (no Xcode in the cloud session). To check on the Mac:
1. Pull `claude/youthful-darwin-8q98xy`, build and run (⌘R, iPhone 17 simulator or the phone).
2. Tap Moonrise on the card: the satellite map should open on the place with an amber line at the rise bearing.
3. Tests: `-only-testing:moonbeam-appTests/MoonMapViewModelTests -only-testing:moonbeam-appTests/LocationViewModelMapTests -only-testing:moonbeam-appTests/BearingLineTests`, then the full suite.

Things to watch: whether the centre pin lines up with the map's true centre under the navigation bar; whether making
the cells buttons for VoiceOver changes any accessibility-tree test; Follow me in the simulator needs a simulated
location (Features → Location).

Next: fix whatever the build turns up, then 6.2 (3D in the style switch).

---

# Step 6.1a: bearing line maths (2026-11-24)

Done: `Features/Map/BearingLine.swift` (great-circle destination point, longitude wrap, 30 km default) and
`moonbeam-appTests/BearingLineTests.swift` (16 cases). ARCHITECTURE.md lists `Features/Map/`.
Earlier commit the same day: Tessa's answers in MAP.md and DECISIONS.md (entry = rise/set cells, 30 km, satellite).

**Tests pass:** Tessa ran `BearingLineTests` on her Mac (xcodebuild, iPhone 17), 2026-11-24. Full suite not run. This cloud session has no Xcode or Swift toolchain. The formula was checked in Python only.
The project uses synchronized folders, so both new files should join their targets automatically.

To verify on the Mac:
`xcodebuild test -project moonbeam-app/moonbeam-app.xcodeproj -scheme moonbeam-app -destination 'platform=iOS Simulator,name=iPhone 17' -only-testing:moonbeam-appTests/BearingLineTests`

Next: 6.1b `MoonMapViewModel` (pin, style Satellite/Explore, follow me, offline, lines for the selected day, tapped
event emphasised) with tests. Then 6.1c the sheet and rise/set cell taps.

Blocked: building and testing need Tessa's Mac (or Remote Control attached to this session).

---

# Step 6.0: map feature spec (2026-11-24)

Done: `docs/MAP.md` (new), PRODUCT.md (feature row, NFR3 now excludes the map), DECISIONS.md entry, STATUS.md line.
Documentation only. No code, build or tests: this cloud session has no Xcode.

Next: 6.1a, `BearingLine` (great-circle destination point) and `MoonMapViewModel` with Swift Testing tests, no UI.
Then 6.1b the sheet, pin and lines; 6.1c entry button and follow-me heading. Each needs a build and test run on
Tessa's Mac.

Blocked / needs Tessa: entry button placement, line length (30 km to start), default map style, offline copy.

---

# Step 5.17: Hello Luna 1.0 (11) signed Release archive (2026-10-17)

Done: `2c4d29e` "Set version 1.0 (11)" (not pushed). Only the app target's MARKETING_VERSION changed, 0.1 to 1.0, in
Debug and Release. The test target, scheme, build number and bundle ID are unchanged.

Archive: `~/Library/Developer/Xcode/Archives/2026-10-17/Hello Luna 1.0 (11).xcarchive`. It should appear in Organizer.
`xcodebuild archive`, Release, generic iOS, automatic signing (`-allowProvisioningUpdates`); ARCHIVE SUCCEEDED in under
10 minutes. The only app warning is the existing MoonTableFormatter `attributed` deprecation.

Inspection:
- App Info.plist: Hello Luna, 1.0, 11, `com.t-alien.moonbeam-app`, MinimumOSVersion 26.0,
  ITSAppUsesNonExemptEncryption false. PrivacyInfo.xcprivacy and the 4 fonts are bundled. arm64 only.
- Signing: `Apple Development: tessa101@gmail.com (Q6GW5GL832)`, team J6EBT8G77E, profile
  "iOS Team Provisioning Profile: com.t-alien.moonbeam-app" (development, get-task-allow true). `codesign --verify
  --deep --strict` OK. This is normal for an Xcode archive: Organizer's Distribute App (App Store Connect) re-signs
  with Apple Distribution and an App Store profile.
- Removed names: 0 hits for all 23 in `strings -a -n 1` and `nm` of the executable. The executable is stripped (1,633
  symbols), so the dSYM (14,729 symbols, UUID matches) was checked as well: 0 hits. Controls found:
  AstronomyEngineMoonService and UserDefaultsOnboardingStore.

No push, upload or install. Next (Tessa): Organizer → Distribute App to the Hello Luna record. The bundle-ID ownership
question from the 5.16 spec still applies.

---

# Step 5.17: archive stopped at step 1, version mismatch (2026-10-17)

Stopped as instructed. The app target's `MARKETING_VERSION` is **0.1** in both Debug and Release
(project.pbxproj lines 341 and 380), not 1.0. Matching: `CURRENT_PROJECT_VERSION` 11 and bundle ID
`com.t-alien.moonbeam-app`. Signing is Automatic, team J6EBT8G77E, minimum iOS 26.0. Only the test target reads 1.0.
Git history shows the app went to 0.1 in `d9eba76` (TestFlight 0.1 build 9), and the version has not been bumped since.
The 5.16 spec's chunk 4 (set 1.0, build 12 proposed) was never run.

Also checked (read-only): `git status` shows nothing modified under moonbeam-app/ (HEAD `56d74c4`).
Nothing changed: no version edit, no build, no archive, push, upload or install.
Needs Tessa: whether to set MARKETING_VERSION to 1.0, and whether build 11 is still right for the 1.0 train (spec
default was 12, since 1.0 (1) to (8 or 9) already exist in App Store Connect).

---

# Step 5.16: test doubles gated behind DEBUG (2026-10-17)

Done: `28413c5` "Step 5.16: gate test doubles and their previews behind DEBUG" (not pushed). Seven doubles are wrapped
in `#if DEBUG`: FakeConnectivityService, FakeHeadingService, FakeLocationService, FakePlaceSearchService,
FakeMoonService, InMemoryPlaceStore and InMemoryOnboardingStore. The preview sections that use them are wrapped too, in
MoonCard, LocationScreen, SearchSheet, MadlibSentence, CompassView and OnboardingView (DebugScreenState was already
gated). The `onboardingStore`/`connectivity` defaults are removed from the view-model inits; tests get them from
`TestDependencyDefaults.swift`. The `LocationScreenScrollingTests` fix (drop `onShowOnboarding:`) is now committed;
HEAD's test target didn't compile without it. DECISIONS entry added. No production code referenced the doubles.

Validation: the Release build (generic simulator, CLI) succeeded. The only app warning is the existing `attributed`
deprecation in MoonTableFormatter; the rest are Vendor `-Wcomma` warnings. The Debug build has nothing new: the same
MoonTableFormatter warning, plus the existing DayStepAnimationTests `init(frame:)` warning. Release binary
(`strings -a -n 1` and arm64 `nm`, demangled too): all 23 names are absent, both the earlier removed names and the seven
doubles. A control check found `AstronomyEngineMoonService` and `UserDefaultsOnboardingStore`. Full suite via the Xcode
runner (iPhone 17): 1656/1682. The 26 failures are the 25 known SentenceToken cases plus the PlaceChangeLayout timing
flake, which passes alone. The CLI test runner hit the sandbox pty error and was stopped at about 10 minutes.

Not touched: the scheme, app icon (now committed separately as `cc5d30b`, not by this run), token SVGs, READMEs.
No version or bundle-ID change, archive, push, upload or install. Next: chunk 4 (version), after Tessa's OK and the
bundle-ID question. Blocked: nothing.

---

# Step 5.16 Chunk 3 — Release binary check (2026-10-17)

Xcode’s manual Build for Profiling completed successfully with no build errors. Configuration: `Release-iphonesimulator`,
universal arm64/x86_64, signed and validated. App:
`/Users/tc/Library/Developer/Xcode/DerivedData/moonbeam-app-fzggunietkvmwhgoyscjktxvsfny/Build/Products/Release-iphonesimulator/moonbeam-app.app`.
Executable: the app’s `moonbeam-app` file (11,492,320 bytes; modified 2026-10-17 16:38:43 -0700).

Binary checks: `strings -a -n 1` (so the 15-byte `Show onboarding` label was included) and arm64 `nm` found none of
`Show onboarding`, `Forget saved place`, `Show debug tools`, `Hide debug tools`, `BuildChannel`, `sandboxReceipt`,
`DebugPanel`, `debugReadout`, `forgetSavedPlace`, `-forceOnboarding`, `-onboardingPage`, `applyDebugLaunchArguments`,
`debugPage`, `forceShow`, or the DEBUG launch-argument property names. This confirms the removed tools and the retained
source-level DEBUG launch path are absent from the optimized Release executable.

Undecided items still ship and were not changed: strings and symbols are present for `FakeConnectivityService`,
`FakeHeadingService`, `FakeLocationService`, `FakePlaceSearchService`, `FakeMoonService`, `InMemoryPlaceStore`, and
`InMemoryOnboardingStore`. `DebugScreenState` and `-screenState` are absent from Release.

Simulator UI hierarchy and screenshots on the normal Los Angeles main screen, at the top and the scroll view’s reported
100% bottom, contained no Show/Hide debug tools, Show onboarding, Forget saved place, or diagnostic readout panel. Normal
date/place and moon-card content remained visible with no layout issue. Runtime limitation: Xcode’s interaction installer
rebuilt and launched `Debug-iphonesimulator`; the restricted `simctl` process could not connect to CoreSimulatorService to
install the already-built Release app. The Release-specific conclusion therefore rests on the successful Xcode Release
build plus direct executable string/symbol inspection; the UI run confirms the same committed removal in Debug.

No version or bundle-ID change, archive, push, upload, or phone installation was performed.

---

# Chunk 2 — TestFlight debug tools removed (2026-10-17)

Removed the temporary Show onboarding / Forget saved place debug panel and compass data readout, their `BuildChannel`
gate and unused wiring, plus only their directly associated tests. The DEBUG launch-argument onboarding path remains.
The undecided fake services and preview data are unchanged.

Validation: Xcode’s completed full-suite result has **26 failed assertions in 25 `SentenceTokenTests` cases**:
24 parameterized `layout(fixture:size:)` cases each fail one Date-label lookup, and `pendingPlace()` fails two Place-label
expectations. This is the same measurement documented previously as 25 known failing cases, including the prior clean-HEAD
comparison, so the removal introduced no additional test regression. The latest Xcode build completed successfully.

Release build limitation: two generic-iOS Release attempts finished in under ten minutes but the sandboxed command-line
Xcode process failed because `swift-plugin-server` returned malformed responses for standard SwiftUI, Observation and
Preview macros. The resulting source errors are cascading macro-expansion failures across unchanged files. An unrestricted
retry is unavailable under the workspace approval policy; no scheme, project setting, app behavior, version or bundle ID
was changed to bypass it. No archive, push, upload or phone installation was performed.

---

# 5.15 status bar scrim (2026-10-17)

Done: `56bb0ad` "Step 5.15: status bar scrim on main screen" (not pushed). `StatusBarScrim` modifier
(`Theme/StatusBarScrim.swift`): `Theme.Colors.bg` → clear, top inset + `extraHeight` 24 pt, opacity over
`rampDistance` 40 pt, no hit testing. Wired above the main ScrollView, below the noCity chevron. Showed on the first run.
Pro Max default + AX5 before/after, at-rest, Reduce Motion: `.agent-reports/5.15-scrim/`. Tests: new 5/5; full
1697: 1671 pass (25 known SentenceToken + PlaceChangeLayout timing, passes alone). Build succeeds.
Report-only: search sheet has no status-bar collision (it's a sheet below the status bar; not checked on screen).
Onboarding landing at AX5 stays clear of it. Other onboarding pages and the failure screen's message scroller weren't checked
on screen. Main bottom padding is 20 pt (`screenMargin`) above the home-indicator safe area and bottom-note inset. The
pinned compass pill is an overlay, and it hides once the dial is on screen, so at max scroll it isn't over the last
content. Next: Tessa's review; the "Related" banner/pill overlap stays undecided. Blocked: nothing. Spec doc
`docs/STEP-5.15-STATUS-BAR-SCRIM.md` left untracked (Tessa's). Staged app-icon changes left as found.

---

# 5.14 cat motion — closed (2026-10-16)

Documentation-only closeout. Ready-to-look retune (§5.2) and landing retune (§5.3/§5.5; final tail 1.40 s second pass)
are done. Tessa verified both on her phone: tail and ear feel, whole-tail bend, landing look-around, frame pacing.
Reduce Motion and VoiceOver not re-checked on device. Remaining 5.14: only the declined-screen load-in (5.14.2), held
for the 5.13 search/cancel design. No code, build or test runs; no install, push or upload.

---

# 5.14 §5.5 Run 3 — landing tail second pass (2026-10-16)

Done: the landing tail is now 1.40 s, ±11.7°, flex 1.00, lag 0.44 (STEP-5.14 §5.3); nothing else changed. Flag for
Tessa: with even weights and a 44% lag the joints partly cancel, so the tip's net swing is about **±5.7°**, a ripple,
not a wide sweep. No seams at the extremes (max joint turn 1.67°); idle starts at rest with no jump. Focused **90/90**.
Full **1572: 1546 pass** (25 known SentenceToken + LocationScreenScrolling SE AX1, which passes alone). Build succeeds.
Next: phone feel check. Blocked: nothing. No install, push or upload. Code `1e9bc53`, Tessa's spec `6f584e8` (not
pushed). Findings: `.agent-reports/5.14-retune-landing-2/findings.md`.

---

# 5.14 §5.4 Run 2 — landing tail and head/paw retune (2026-10-16)

Done: the landing cat's vector tail bends (Run 1's `IllustrationTailBend`, 7 masked bands, flex 0.80, lag 0.15,
0/+13.8/0/−13.8/0° over 4.05 s), and the head/paw looks −3.2/+3.3° over 9.30 s, per STEP-5.14 §5.3. Joints hold rest
until their lag passes, so the loop still starts at rest as the entrance lands (1k unaffected). No seams at the
extreme poses; still residual max 19/255. Focused **82/82**. Full **1564: 1538 pass** (25 known SentenceToken +
PlaceChange blank-ink, which passes alone). Build succeeds. Simulator: SE 3 default fits Get started; xxxLarge, AX3,
AX4 look right; 12 s recording. Reduce Motion not observed in the simulator (toggle didn't apply). Frame cost not measured.
Next: phone review (calm feel, Reduce Motion, VoiceOver, pacing). 5.14.2 stays held for search/cancel design.
Blocked: nothing. No install, push or upload. Code `e9a96bf` (not pushed). Findings: `.agent-reports/5.14-retune-landing/findings.md`.

---

# 5.14 §5.4 Run 1 — ready-to-look tail and ear retune (2026-10-16)

Done: the ear flicks to −21° over 5.35 s, and the tail bends (7 nested raster bands of `rtl-tail.png`, flex 0.95, lag 0.30,
0/+20/0/−15/0° over 2.25 s), per STEP-5.14 §5.1–5.2. Flex 0 / lag 0 equals the rigid swing (tested); Reduce Motion keeps
every joint at identity. The bands clear-then-draw with aliased edges, so there's no doubled alpha at the translucent
tail base and no see-through seams. No gaps at the extreme poses; a one-row outline residual (23 px, ≤37/255) is flagged.
Focused **86/86**. Full suite **1543: 1514 pass**: 25 known `SentenceTokenTests`, plus 4 newly seen
(`LocationScreenScrollingTests` ×3, `PlaceChangeLayoutTests` blank-ink) that pass alone. Build succeeds. Frame cost not
measured. Stills and a 12 s recording are in `.agent-reports/5.14-retune-rtl/`.
Next: Run 2 (landing retune, reuses `IllustrationTailBend`). Phone: motion feel, outline residual, frame pacing.
Blocked: nothing. No install, push or upload. Code `a7d3941` (not pushed). Findings: `.agent-reports/5.14-retune-rtl/findings.md`.

---

# 5.14 ready-to-look — telescope replaced by 1k (2026-10-16)

Permission off (launch and explicit) draws the 1k ready-to-look cat. The `rtl-*` rasters are byte-identical and
native, the moon disc is vector, and the stack is tail, body, head, ear. The ear nests in the head and the breath
wraps all, with the handoff's pivots and independent loops. 1h's star is kept, unchanged, at **(370, 118)**. The halo
is hidden, as in the source (Tessa to confirm). Build succeeds. Focused suites **210/210 pass** (Xcode, iPhone 17). Full suite **1528 cases: 1502 pass, 26 fail**, all pre-existing and outside this change: 25 `SentenceTokenTests` accessibility-tree lookups (also fail alone; failed identically on clean HEAD in 5.14.0) and one `PlaceChangeLayoutTests` timing bound (passes alone).
Simulator stills and a 16 s idle recording are in `.agent-reports/5.14-ready-to-look/`. Next: Reduce Motion, VoiceOver and
phone review; Tessa to confirm the halo and star. No install, push or upload.
Code: `ff355b0` (not pushed). Findings: `.agent-reports/5.14-ready-to-look/findings.md`.

---

# 5.14.0 — searching cat implemented; verification checkpoint (2026-10-16)

The landing now uses the existing D2 searching vector as five full-canvas slices: halo, disc, tail, body and a
combined still head/paw layer. It runs the shared halo/disc breath plus only 1a's calm 4.2 s tail sway; motion starts
when the 300 ms art load-in lands and the shared lifecycle removes the timeline under Reduce Motion, off-screen and
in background. Responsive art is 240 × 312 by default, 160 × 208 at xxxLarge, 96 × 124.8 at AX1–AX3, hidden at
AX4+, on the existing scrollable page with 24 pt top spacing. 5.14.1 load-ins, accessibility behavior, token feedback,
upsell/loader/declined/search paths and later artwork are unchanged.

Validation: four edited Swift files have no Xcode diagnostics; Debug project build succeeds in 10.962 s with no
errors; all five slices are vector-only and metadata-free. Xcode's focused test action stalled twice without output
(stopped at ten minutes, then a one-minute bounded retry), so no full suite was attempted. The one lean preview also
failed before rendering (`noBuildDescription(...cancelled)`). Simulator/device visual checks therefore remain for
iPhone 17 and SE 3 default, large text, AX4+, Reduce Motion, VoiceOver order and a short entrance/idle recording.
No phone installation, commit, push or upload. Full findings: `.agent-reports/5.14.0-findings.md`.

---

# 5.13.4 — closed; next chat 5.14 (2026-10-16)

Closeout committed as `9b1181a` (not pushed). Closed at Tessa’s request. Implementation `959053d`; saved Xcode full suite independently verified: **891 tests / 1515 cases pass**. No phone verification/install or push claimed. The old paused handoff is superseded. Next-chat context: `.agent-reports/5.14-handoff.md`. Documentation-only closeout; no tests rerun or new implementation.

---

# 5.13.4 — sentence token buttons (2026-10-16)

Committed as `959053d` (not pushed). Sentence date/place tokens are now real buttons over native text-layout fragments: wrapping and shared scale stay intact, every fragment is at least 44 pt, and the shared 100 ms pressed look applies. VoiceOver uses those same visible buttons; the old URL links/accessibility stand-ins and drift allowlist are gone. Focused **28/28** and full suite **891 tests / 1515 cases pass**. Default + AX5 previews reviewed. Screenshot-heavy place-change timing guard widened 200 → 250 ms for repeatable full-suite capture overhead, still below the removed 400 ms delay. Report: `.agent-reports/5.13.4/findings.md`. Physical-phone tap/VoiceOver check remains; no install or push.

---

# 5.5 — closed (2026-10-16)

Closeout committed as `ced13b9` (not pushed). Tessa accepted the work and requested closeout. **5.5a–5.5d complete; removed from the active queue.** Latest full validation: 889 tests / 1490 cases pass, plus 12 focused onboarding reachability cases. Review commit `519dceb`; compass `23c62be`. Device checklist retained for reference, without claiming an independent agent device pass. Next separate work: 5.13.4 sentence-token tap targets/feedback, then remaining 5.14 cat/onboarding work when artwork is ready. Search-flow design remains with Tessa. Documentation-only closeout; no tests rerun, install or push.

---

# 5.5d — simulator review checkpoint (2026-10-16)

Committed as `519dceb` (not pushed). Reviewed 40 hosted flow cases at both phone dimensions: AX1/AX5 onboarding, failure screens, calendar/search, plus AX5 searching and permission loaders. Added touch-scroll, horizontal-fit and bottom-reachability coverage, including native UIKit text traits. No product code changed. Full suite **889 tests / 1490 cases pass**; final onboarding real-scroll assertion **12/12 pass**. Source review of VoiceOver/focus and Reduce Motion is recorded separately from device verification. **5.5d remains open for physical-device sign-off**: spoken order/focus, motion feel, keyboard/sheet gestures and compass-letter enlargement. Checklist and contact sheets: `.agent-reports/5.5d/findings.md`. No phone install or push.

---

# 5.5c — compass accessibility (2026-10-16)

Committed as `23c62be` (not pushed). AX dial keeps its width-safe target size; wrapped lock readout reserves natural height and uses a rounded panel. Letters cap at 17 screen points and expose Large Content Viewer. Existing pinned-bar/readout gating retained. Reviewed twelve compass captures; full suite **885 tests / 1450 cases pass**. Report: `.agent-reports/5.5c/findings.md`. Next: 5.5d whole-flow large text, VoiceOver and Reduce Motion, then physical-device checks (including letter enlargement). No phone install or push.

---

# 5.5b — card edge-case pass (2026-10-16)

Committed card step `480a672` (not pushed). Reviewed nine event/status scenarios at both phone card widths, default + AX1–AX5 (108 renders), plus nine lock checks. Fixed empty AX guidance space and placed AX time-zone labels after the complete time. SE connector still hides when its minimum gap does not fit. Full suite **883 tests / 1441 cases pass**. Test-only compass frame-clock repair is `cca3cb0`; app compass unchanged. Findings and lean image set: `.agent-reports/5.5b/`. Tessa confirmed the prior scrolling fix on device. Next: 5.5c compass overlap/sizing/Large Content Viewer. No phone install or push.

---

# 5.5b validation: compass frame test repaired

Committed test-only repair `cca3cb0`: wait for injected headings and control the entrance clock independently of image-capture speed. App compass code unchanged. Full combined working-tree suite: 883 tests / 1405 cases pass. Card layout and matrix work remains to be committed.

---

# 5.5a.1 — large-text scrolling restored (2026-10-16)

Committed as `d4106af` (not pushed). Reproduced Tessa's scrolling report in the actual LocationScreen: all six AX1/AX3/AX5 cases at SE/iPhone 17 dimensions failed because the scroll content was fixed to one viewport. Changed that to a viewport minimum so longer content has its natural scroll range. Six bottom-reachability cases and two prompt collapse/expand cases now pass; full suite **881 tests / 1324 cases pass**. Report: `.agent-reports/5.5a/scrolling-followup.md`. No phone installation or push. Next remains 5.5b, followed by compass/whole-flow accessibility review.

---

# 5.5a — moon card accessibility, first pass (2026-10-16)

Committed as `e6b14da` (not pushed). AX card header now has a 64 pt glyph above text and equal-width 60 pt day buttons in their own row. AX time/day-period rows allow the rise/set pair to fit through AX3 for the reviewed fixture; AX5 stacks it. Status grows with its actual content. Final full suite: **879 tests / 1316 cases pass**. Ten hosted geometry checks and ten full-height card renders reviewed. Findings: `.agent-reports/5.5a/findings.md`. Next: 5.5b event/status edge cases and SE connector, then compass and whole-flow review. Phone, scrolling and VoiceOver checks pending; no device install or push.

---

# 5.13.3e calendar scroll-height follow-up — 2026-10-16

The headline and initial calendar fixes are committed as `87028cc` and `f6bc5b1`. Review found the calendar sheet collapsing on scroll in the saved SE AX1 evidence. Follow-up code now fits from scroll content size plus its top inset, never global edges. Six sizing regression cases added; Xcode full suite **878 tests / 1307 cases pass**. iPhone 17 and SE3 large-text fixtures show the complete month; repeated scroll attempts do not collapse the settled sheet. Full matrix, overflowing-scroll and physical phone checks remain. Committed as `e60bb14`; no device installation or push. Details: `.agent-reports/5.13.3e/scroll-height-followup.md`.

---

# Build 5.13.3c: calendar toolbar buttons back on the system style: 2026-10-15 (done)

Commits (not pushed): `5b80b71` checkpoint (fix + drift-test toolbar rule + before shots), then the follow-up with
the after shots, findings and docs. `.agent-reports/5.13.3c/findings.md`.

- Fixed: "Today" in full at every size on iPhone 17 and SE 3 (iOS 27 sims); Cancel fits beside Done at AX sizes.
  The system now shortens the title when Done shows (buttons get their full width).
- Cause, confirmed with probes: any custom `ButtonStyle` on a toolbar item squeezes it. The 44 pt frame wasn't
  the root cause, and the dimming didn't stack. STEP-5.13 §4 says "double-dimmed": flagged, not edited (your
  untracked file).
- Drift test: toolbar Buttons must have no custom style; the mutation check (`.inline` back on Today) fails as
  it should. Search sheet Clear/Cancel stay `.inline` (not toolbar items). `.inline`/`.row` audit: no other
  toolbar items; `.row` in the search List is fine.
- Tests: drift 3/3; full suite in Xcode (iPhone 17) 1301/1301.
- Shots: before 17/18, after 17/18 (+4 search). `se3-ax3-today` can't be taken: the headline overlaps at AX3 and
  hides the "today" link.

Needs Tessa:
1. **Disabled Today looks enabled** (cream, no dimming). The app root's `.foregroundStyle(textPrimary)` reaches
   sheets and overrides the toolbar's tint and disabled gray. The same in build 10. Fix options in findings.
2. Separate bugs seen: the headline overlaps itself at AX sizes (SE AX3: the calendar can't be opened from today);
   the SE's medium calendar sheet hides the last week; the headline's accessibility frames are off.

Device: Debug build of `5988dc8` installed on the T2 iPhone (devicectl, generic iOS build, first try). This line is
uncommitted.

Next: your call on 1. Phone check: the calendar toolbar on iOS 26.6.2 (only iOS 27 was checked here).

---


# Build 5.13.3 finish: resume edits + drift test (STEP-5.13 §4): 2026-10-15 (done; stopped)

Done (not pushed):
- `7090bc0` part 2b: the resume edits, verified. Dialog Close `.plain` → `.inline` (keeps its gray and 44 pt;
  preview checked), compass guide row `.plain` → `.row`, ‹ › hold 90 → 100 ms (`PressHold.minimum`) + its test.
- `3c11aaf` part 3: `ButtonStyleDriftTests` (3). Scans the app sources; every `Button` must get its innermost
  `.buttonStyle` from a style whose body applies `.pressFeedback` (derived, not listed), or `DayStepButtonStyle`
  (own look, hold = `PressHold.minimum`, asserted). Allowlist: exactly 1 in `MadlibSentence.swift`, the tokens'
  VoiceOver stand-in Buttons in `.accessibilityChildren` (the drawn tokens are Text links), comment → 5.13.4. The
  exact count makes the entry fail once 5.13.4 lands. Tokens, copy and the search flow not touched.

Verify: full suite in Xcode (iPhone 17) **1298/1298** before part 3, **1301/1301** after. Mutation check: guide row
back on `.plain` → the drift test fails with `Features/Compass/CompassGuideRow.swift: line 56: .plain`; reverted.

For Tessa (phone): the guide row's press scale (0.96) moves the avatar centre the ring swap reads live, about 5 pt
in x, for the 100 ms hold + 150 ms spring after tapping the row. The ring's travel may start ~5 pt off and correct.
Small, but worth a look on the T2 (not installed this run; the T2 still has `4a2f142` + these edits from before).

Next: 5.13.4 (sentence tokens' pressed look; remove the allowlist entry). 5.13.1/.2 still on hold (cancel-search).

---


# Build 5.14.1: onboarding load-ins, landing and upsell (STEP-5.14 §2): 2026-10-15

**5.13.3 is not done.** Parts 1-2 are committed (`98f1d93`, `7b03608`). The resume edits (dialog Close → `.inline`,
compass guide row → `.row`, ‹ › hold 90 → 100 ms + its test) are in the working tree, uncommitted and unverified on
their own; part 3 (the drift test) isn't written. Left untouched, and not in this commit.

Done (this commit, not pushed):
- `ContentLoadIn` gets `.index(n)` / `contentLoadIn(index:)`: same 8 pt rise, 300 ms ease-out, 150 ms stagger, Reduce
  Motion fade only; loads in once, no replay, no "Aha". Main screen unchanged.
- Landing: moon, "Moon Signal", tagline, Get started. Upsell: moon, title, body, Precise Location box, Use my
  location, Search for a city instead.
- Between screens: the old page fades out in 0.2 s, then the new one loads in (`OnboardingScreenChange`,
  `OnboardingView.displayedStep`). No slide or push.
- VoiceOver `ScreenChanged`: now 150 ms after the swap (the title has started), not at the step change.
- Not touched: "That's okay for now" (still an instant swap), copy, button behaviour, moon glyph + halo.

Verify: build OK; full suite in Xcode (iPhone 17) **1298/1298** (+5 `OnboardingScreenChangeTests`). Recordings
measured frame by frame: fade-out 0.18-0.19 s; blocks start ≈ 0.15 s apart in order; rise ≈ 5 pt at 30% in,
0 pt under Reduce Motion. `.agent-reports/5.14.1/findings.md`.

Caveats: the recordings are **simulator** (iPhone 17), not device: the T2 can't be recorded from here. The `.mov`s
are on disk, not committed (as before). VoiceOver timing is unit-tested, not heard. The tree's uncommitted 5.13.3
edits were present for the tests, recordings and T2 build.

Commit: `4a2f142`. Device: Debug build of `4a2f142` installed on the T2 iPhone (devicectl, generic iOS build; the
first install hit "connection reset by peer", the retry worked). It also contains the uncommitted 5.13.3 edits.
This line is uncommitted (one commit was asked for).

Next: Tessa's phone check (feel of the 0.2 s fade + stagger, VoiceOver lands on the upsell title, device recording).
Then 5.14.2 ("That's okay for now" load-in) or the cat (needs `d2-searching` sliced). Blocked: 5.13.3 part 3 waits
on the uncommitted resume edits being verified and committed.

---


# Build 5.13.3: tap feedback on every control (STEP-5.13 §4): 2026-10-15 (paused for Tessa)

Done (not pushed):
- `98f1d93` part 1: shared `PressFeedback` holds the pressed look ≥ 100 ms (`PressHold`, value type), action on
  release, animation still scoped to scale/opacity, Reduce Motion opacity-only and held. `PressHoldTests` (6).
- `7b03608` part 2: new shared `.inline` and `.row` styles. Search sheet Cancel, Clear, Use my location, recents,
  suggestions; calendar sheet Today, Cancel, Done. SearchSheet preview checked.
- Debug panel / TestFlight tools: already on `.textLink`, so they get the hold with no change.

Verify: build OK; full suite **1293/1293** (Xcode, iPhone 17). Not done: phone check (T2), drift test.
Run destination was "Any iOS Device" (left from build 10 archive); switched to iPhone 17.

Blocked, needs Tessa:
1. **Sentence tokens aren't Buttons.** They're `AttributedString` links inside one `Text` per line (for the shared
   scale and wrapping). A link can't take a ButtonStyle or a 44 pt target. Options: (a) keep one Text per line and
   draw the pressed token with a `TextRenderer`, with 44 pt tap targets placed over the token runs' bounds
   (keeps layout; most code); (b) split lines into Text + Button pieces in a flow layout (simpler press, but
   changes how lines wrap and touches `MadlibScale`).
2. **Two `.plain` buttons not in the list:** the Location Off dialog's Close (safe to move) and the compass guide
   row (scaling the row moves the avatar centre it reports for the swap, so needs a phone check). Move both?
3. **‹ › hold is 90 ms** (`DayStepButtonStyle`, its own style). Raise to 100 to match "every control"?

Next: part 3, the drift test (no `Button` in the app target without a shared style), once 1 and 2 are settled,
since it would fail today on them. STATUS/DECISIONS lines appended but not committed (files hold Tessa's uncommitted
5.13 edits).

---


# TestFlight build 10 preparation: 2026-10-14 (ready to archive)

Commits (not pushed): `c205672` Release: bump build to 10 (app Debug + Release; tests target stays 1;
MARKETING_VERSION stays 0.1). `3dc28b7` reports. `5cefc1e` Docs: `docs/TESTFLIGHT-BUILD-10.md`, STATUS (item 7,
sizing + simplification done), DECISIONS (5° ticks closed). Cleanup: `docs/LOCATION-SHEET.md` unstaged (working copy
== HEAD). CLAUDE.md already said 862 tests / 1287 cases (`9db2b21`), so no commit for that.

Verify: full suite in Xcode (iPhone 17) **1287/1287 pass**. Release build (generic iOS, unsigned) **BUILD SUCCEEDED**
in 19 s. **One new warning** vs a Release build of `d9eba76`: `LocationScreen.swift:348` 'contentSpace' main-actor
static in a Sendable closure (from `45c2717`; not fixed). Bundle: Moon Signal, 0.1 (10), iOS 26.0, encryption false,
PrivacyInfo present; DEBUG code absent; Show onboarding / Forget saved place / BuildChannel present.

Cleanup survey: no new TODOs, prints or commented-out code in this session's changes. Left as is (from earlier):
`MoonTableSpike.run()` still runs at every launch in Release and prints to the console (`moonbeam_appApp.swift:30`);
untracked `moonbeam-app/moonbeam-app/.DS_Store` (ignored).

Left uncommitted: `docs/STEP-5.10a-TELESCOPE-REDRAW.md` (as asked); `design/d2-luminous-calico/sleeping/` (question
for Tessa). Not done: archive, upload, push (Tessa's).

Open for Tessa: the telescope correction says the shipping art (Option A) isn't the one she wanted; ship anyway or
hold? Fix the new warning before archiving? Keep or drop the sleeping/ folder?

---


# Test: deflake compass entrance timing tests: 2026-10-14

Done (`060523f`, not pushed, test-only): `EntranceSleeper` (private to `CompassEntranceTests.swift`, test target)
exposes `isWaiting`. `waitsForHeading` and `lateHeadingTurnsFromNorthUp` wait for it before checking / firing.
`readoutFadesWhileLocked` raced in the shared `settle(_:at:)` helper, and `isWaiting` alone didn't fix it: the
settle and heading waits are both 0.5 s and the superseded heading wait stays pending, so `fire()` could end only
the stale wait. `settle` now waits for the heading wait, then one more request, before firing. No app code changed.

Tests: full suite 3x in Xcode (iPhone 17): **1287/1287, 1287/1287, 1287/1287**. (`xcodebuild test` still blocked
by the sandbox: "Pseudo Terminal Setup Error".) Before the helper fix, runs showed 1 and 5 failures (the other
`settle` callers hit the same race).

Left uncommitted (not this task): the staged `docs/LOCATION-SHEET.md` is the pre-`0c1599f` text (working copy
matches HEAD), so committing the index would undo that cleanup; `docs/STEP-5.10a-TELESCOPE-REDRAW.md` (telescope
correction, pending work); untracked `design/d2-luminous-calico/sleeping/`. Xcode run destination now iPhone 17
(was T2 iPhone).

Follow-up (`9db2b21`): CLAUDE.md's test count updated, 622 / 923 → 862 tests / 1287 cases. Checked: the staged
`LOCATION-SHEET.md` is byte-identical to `0c1599f^` (blob `c14e788`), so `git restore --staged
docs/LOCATION-SHEET.md` would lose nothing. Not done: the question to Tessa timed out, and it's her index.
Stopped here.

---

# Build 5.12b.3b part 2, the location swap + VoiceOver focus: 2026-10-14

Done (`8bb7ec9`, not pushed): the location off ↔ on swap per §5.2, on existing timings only (`LocationOffSwap`).
**Off to on:** the block that was showing is held, not interactive (a `LocationOffBlock` snapshot, since granting
clears the prompt's state), until a *newer* entrance is past `.waitingForHeading`. Then one crossfade: block out
200 ms, dial in 300 ms. **0 empty frames** (was 13). **On to off:** dial out 200 ms, then the block in 300 ms with the
8 pt rise (was a 13-frame crossfade). Reduce Motion: the same, no rise. The bottom note and pinned bar wait for the
dial; each side has its own transition, so the bottom bar's animation no longer leaks in. 3a's collapse/expand
untouched.

VoiceOver: Maybe later → row, row → S1's body (after 3a's 740 ms, user-initiated only), location on → the dial once
its fade-in is over. All via `@AccessibilityFocusState`; nothing posted by hand (not `ScreenChanged`: the screen hasn't
changed).

Edge cases (tested): revoked during the hold → the live block in place (S1, since the grant cleared Maybe later);
backgrounded during the hold → still held, the next entrance ends it; a stale entrance from before Settings can't end
it. Not held: off → hidden (would need a time limit).

Tests: `LocationOffSwapTests` 10 new. Focused suites **212/212** in Xcode (iPhone 17); full suite not run.
**Already failing, not from this change:** 3 `CompassEntranceTests` (a `fire()`-before-sleep race), failing with or
without this change.

Evidence: `after.mov` + frame crops in `.agent-reports/5.12b.3b-swap/` (simulator). **Not captured:** a Reduce Motion
recording, any phone recording, and a VoiceOver transcript (VoiceOver doesn't run in the simulator; the agent can't
drive the phone).

**Please look on the phone:** both swaps; the three VoiceOver moves; whether the old on-to-off order (dial fades, then
the block cuts in) is gone.

Device: Debug build of `8bb7ec9` installed on the T2 iPhone (devicectl; built for generic iOS because xcodebuild
timed out while the phone was "connecting"). Xcode run destination back on T2 iPhone. Stopped here.

Note: Tessa's `0c1599f` / `45c2717` landed during the run. Part 2 is built and tested on top of them. Her staged
`docs/LOCATION-SHEET.md` and `STEP-5.10a-TELESCOPE-REDRAW.md` are left out of this commit.

---

# Build 5.12b.3b part 1, location swap reproduce-and-diff: 2026-10-14

Done (`390bb19`, not pushed): recorded both swaps on the iPhone 17 simulator through Settings (`before.mov`, real
capture timestamps). **Off to on:** the prompt leaves at frame 918, then **13 frames of empty slot**, dial first
visible at frame 939, fully in about frame 955. **On to off:** a **13-frame crossfade** (frames 380–394), dial and
prompt at part opacity together, no gap.

Cause: §5.1 confirmed (plain `switch`, no transition; dial held out by `.waitingForHeading`), **with one correction**:
the bottom bar's `.animation(value: bottomNote)` on the whole scroll view catches the swap whenever a note changes in
the same update, turning the cut into a 0.3 s fade. The fix must run the swap on its own transaction. The phone
video's on-to-off order (dial fades, then the block cuts in) isn't reproduced here. No code changed. Findings:
`.agent-reports/5.12b.3b-swap/findings.md`.

The simulator recorder was stuck ("Host recording is already in progress", from the 3a run); rebooting the iPhone 17
simulator fixed it.

Next: part 2 (the swap + VoiceOver focus).

---

# Build 5.12b.3a part 2, one-container transition: 2026-10-14

Done (part 2 commit, not pushed): a single 740 ms timing table/evaluator and TimelineView drive the S1 ↔ row transition;
expand mirrors collapse on `cubic-bezier(0.32, 0.72, 0, 1)`. The card animates measured 381/76 pt heights and 24/20
corners; the ring scales 1 → 52/180 and travels the measured vector ≈(-142, -71.3). Reduce Motion is a 200 ms
crossfade/height change with no scale move. Hit testing and VoiceOver expose only the correct destination; row state and
copy are retained. Build passes; motion/phase tests 14/14 pass.

Evidence: `.agent-reports/5.12b.3a-container/`. Direct after-video/60 fps extraction is unavailable because the Xcode
interaction API has no recorder and sandboxed simctl cannot reach CoreSimulatorService. The report records a remaining
automation discrepancy: delayed screenshots sometimes show the ScrollView presentation shifted while its logical
hierarchy and card geometry remain fixed. Part 1 is `ab12a9d`.

---

# Build 5.12b.3a part 1, S1 in the card: 2026-10-13

Done (`ab12a9d`, not pushed): S1 and the row are one outlined card (`LocationOffCard`). Expanded: ghost 180 pt, 20 pt from
the top, body 12 under it (no title), Turn On Location, Maybe later; **381 pt** on iPhone 17 (spec estimate about 386).
Collapsed: the card is the 78 pt row (one border; warm fill for S3–S6). Plain swap still; flag, reopen, S2–S6 and the
restricted chip unchanged. Focused tests 152/152 pass in Xcode; full suite not run. Screenshots (default, AX3, row)
and the "before" frame analysis (1-frame cut each way): `.agent-reports/5.12b.3a-container/`.

Next: part 2 (the collapse/expand transition), then install.

---

# Build 5.12b.2 part 3, guide row UI: 2026-10-13

Done (`6e113a3`, not pushed): the real guide row. S2 is quiet (sleeping calico, hairline border, gray chevron); S3–S6 are
warm (awake calico, #211A1F fill, warm border, amber subtitle and chevron). Avatars are the prepared PNGs in
`Illustrations.xcassets/locationGuide` (Original, decorative). One button, label = title + subtitle, hint "Shows the
moon compass preview."; wraps at AX sizes; tap reopens S1. DEBUG `-screenState locationGuide.s2…s6`. Focused tests
251/251 pass in Xcode; full suite not run. Screenshots S2–S6 + S4 at AX3: `.agent-reports/5.12b.2-row/`.

Earlier today: 5.12b.1b (`cfa2db5`) S1 polish, and 5.12b.2 part 2 (`4326dc0`) guide logic.

**Please look:**
- the row's VoiceOver reading on the phone
- countdown wording "2 hr 15 min" vs the card's "2h 15m" (one function to change)
- not built yet: the §3.3 VoiceOver focus moves, which go with the 5.12b.3 transitions

Device: Debug build of `6e113a3` installed on the T2 iPhone (devicectl, first try). Xcode run destination back on T2 iPhone.

Next: Tessa checks S1 and the row on the phone, then 5.12b.3 (transitions).

---

# Build 5.12b.2 part 2, guide logic: 2026-10-13

Done (`4326dc0`, not pushed): pure `LocationOffGuide` (S2–S6 per §3.1: today only; 3 h / 60 min / under-a-minute /
+15 min rules; 5.11 up rule; this pass's rise; after-midnight next rise) and `LocationOffGuideFormatter` (copy;
countdown wording in one function). Minutes use the card's rounding, now shared as
`UpNowFormatter.countdownMinutes`. `CompassViewModel.locationGuide` updates on the card's existing 60 s clock. No UI
yet. Tests 175/175 pass in Xcode; full suite not run. Notes: `.agent-reports/5.12b.2-row/findings.md` (part 2).

Next: part 3 (row UI, avatars, DEBUG states, screenshots), then install.

---

# Build 5.12b.1b S1 polish: 2026-10-13

Done (`cfa2db5`, not pushed): PREVIEW is a plain gray word (no pill, capped at `.xxxLarge`); S1 title removed; the ghost
arc follows the sky (via south at or north of the equator, via north south of it; tested with Sydney); no rise and no
set means no moon marker. Focused tests 136/136 pass in Xcode; full suite not run. Evidence:
`.agent-reports/5.12b.2-row/` (part 1).

Next: 5.12b.2 part 2 (LocationOffGuide logic), then part 3 (row UI), then install.

---

# Build 5.12b.1a plain ghost ring: 2026-10-13

Done (`893d25b`, not pushed): the S1 ghost is now the handoff's **plain ring**, drawn for this. That's the ring, a solid
clockwise rise→set arc with 6-unit end dots, the moon marker (live moon if it's up, otherwise the arc's midpoint), the
"N", and a fixed north tick, at 0.42 opacity with a 1.2 blur, turning on the same 12 s loop. It no longer uses
`CompassDial` (whose temporary label flag is removed). The placement is pure and tested (`CompassGhostGeometry`, which
matches the mock's 115°/243° sample). PREVIEW is Nunito Sans SemiBold 11, caps, 0.12 em. New DEBUG
`-screenState locationOff.moonDown`.

Checked: focused tests **172/172 pass** in Xcode. Full suite not run (sandbox PTY). Simulator: S1 moon down, moon up,
Reduce Motion (still, identical frames), AX3 (no clipping). Evidence + findings: `.agent-reports/5.12b.1a-ghost/`.

**Please look:**
- the clockwise arc goes the wrong way for southern-hemisphere passes
- the PREVIEW pill grows with Dynamic Type and covers the ring at AX3
- the live moon marker shows on a day with no rise or set

Device: Debug build of `893d25b` installed on the T2 iPhone (devicectl, first try). Xcode run destination back on T2 iPhone.

Next: Tessa checks the ring on the phone and decides the three open items, then 5.12b.2 (row states, avatars).

---

# Build 5.12b.1 location-off prompt (S1): 2026-10-13

Done (`f6743b3`, not pushed): location off now shows S1. That's a ghosted copy of the **live dial** (210 pt, opacity
0.42, blur 1.2) carrying the day's real rise/set/arc and the moon if it's up, turning on the 12 s loop under its fixed
needle, with a PREVIEW pill over it. Then "Your moon compass is ready", "With location on, you'll see the live compass
to point your way", Turn On Location and **Maybe later**. Reduce Motion, the background and off screen show the still
0° frame. Maybe later sets `locationPromptDismissed` (OnboardingStore + fake; cleared on grant, by Show onboarding,
Forget saved place and `-resetOnboarding`) and shows a placeholder "Compass guide is waiting" row. Tapping the row
reopens S1 for this launch. `showsLocationOffTeaser` → `showsLocationOffPrompt`. Restricted keeps the chip. Cartoon
compass, its 6 imagesets and tests are deleted. New DEBUG `-screenState locationOff.dismissed | locationOff.restricted`.
OnboardingStore is a fine home (see findings).

Checked: focused tests **223/223 pass** in Xcode (prompt, store, onboarding triggers, loader flow, compass VM).
**Full suite not run**: `xcodebuild test` is still blocked by the sandbox PTY; I stopped it at 10 min. Simulator
(iPhone 17): S1 default, Reduce Motion (still, byte-identical frames), AX3 (no clipping), placeholder row, restricted
chip; Maybe later → row → S1 round trip works. Fixed a doubled VoiceOver button on the row. Evidence + findings:
`.agent-reports/5.12b.1-prompt/`.

**Please look:** because the ghost reuses the real dial, it shows the face, ticks, numbers and dotted arc, not the
handoff's plain ring with a solid arc. With the moon down, the arc is very faint. PREVIEW uses system mono because IBM
Plex Mono isn't bundled (adding it would need your OK).

Device: Debug build of `f6743b3` installed on the T2 iPhone (devicectl, first try). Xcode run destination back on T2 iPhone.

Next: Tessa checks S1 on the phone (motion, VoiceOver on the row and Maybe later), decides on the ghost look and Plex
Mono, and runs the full suite in Terminal. Then 5.12b.2 (row states S2–S6, avatars).

---

# 5.12a location sheet restyle — 2026-10-13

Done (`bcff3ac`, not pushed): `LocationOffDialog` restyled per `docs/LOCATION-SHEET.md` §1–§5. It keeps the system
floating sheet (it already matches §3: 8 pt inset, ~50% scrim, ~35–40 pt corners), with a `surfaceRaised` fill and one
detent fitted to the content. Young Serif title, path in a `surface` group, `.primary` pill plus a new `.outlined`
secondary, and Close. Secondary now "Search for a city instead" (shared title). Copy, actions and
`LocationFailure+Copy.swift` unchanged; teaser and telescope untouched. New DEBUG `-screenState locationOffDialog.*`
routes, added before the baseline capture so restricted could be shown.

Checked: before/after on iPhone 17 + SE 3 at default and AX3 (no clipping or overlap). Close, outside tap and grabber
each dismiss; search opens after the sheet closes. VoiceOver order matches §5. Focused tests (LocationViewModel*,
OnboardingMainScreen, CompassViewModel) **216/216 pass** in Xcode. Full suite not run. Evidence + findings:
`.agent-reports/5.12a-location-sheet/`.

Device: Debug build of `bcff3ac` installed on the T2 iPhone (devicectl, first try). Xcode run destination switched back to T2 iPhone.

Next: Tessa checks the sheet on the phone (VoiceOver on the path, Open Settings → return), decides §6 open items
(Close, 56 vs 52 pt primary, promoting search), and runs the full suite in Terminal.

---

# 5.12 location-off teaser (option 1b) — 2026-10-12

Done (`f52cd00`, not pushed): the uncommitted teaser code is built and checked on the simulator. Only fix: `@MainActor` on
`CompassTeaserTests` (main-actor statics). Added a "Location off, restricted" `CompassView` preview, because no
`-screenState` reaches the home screen with restricted access. Docs: DECISIONS/STATUS/COMPASS updated; design/1.8 added.

Tests: CompassTeaserTests 10/10, CompassViewModelTests 112/112 pass. **Full suite not completed**: `xcodebuild test` hung
because the sandbox blocked the runner's pseudo terminal; Xcode RunAllTests ran ~16:16–17:50, then failed (incomplete
result bundle). Simulator: teaser, Reduce Motion (settled, still) and AX3 (wraps, no clipping) on iPhone 17; restricted
chip in a preview. Screenshots + findings: `.agent-reports/5.12-teaser/`.

**T2 iPhone install: done (2026-10-13).** The phone showed as available again. The first install attempt failed with
"connection reset by peer" (the wireless link dropped); the retry worked. The Debug build of `f52cd00` (with the teaser) is on the phone.
Xcode's run destination was left on "iPhone 17" (the T2 iPhone wasn't in the list to switch back to).

Next: Tessa runs the full suite in Terminal, checks the teaser on the phone (motion, VoiceOver), and confirms with design
that restricted keeps the chip.

Test (Tessa, Terminal):
  xcodebuild test -project moonbeam-app/moonbeam-app.xcodeproj -scheme moonbeam-app \
    -destination 'platform=iOS Simulator,name=iPhone 17'

---

# 5.10a telescope redraw — 2026-10-12

Chunks 1–3 done (committed, not pushed). Chunk 1: five `permissionOff_*` layers from `design/1.7-telescope-redraw/A-lit-left/`
imported byte-identical (old four replaced, `permissionOff_lensGlint` added), all vector, no fallback needed.
`IllustrationSpec.permissionOff`: lens glint layer + `Part.lensGlint` (opacity track, rides the tube), tube/glint
pivot (204, 330), moon (190, 203), star (326, 150). App target builds; preview renders the new art.

Chunk 2/3 done: IllustrationSpecTests updated (tube/glint pivot 204,330, permission-off moon 190,203, star
326,150, five layers, glint rides the tube) plus new pivot-conversion test; IllustrationMotionTests gains glint
stop sampling (10 offsets), eased midpoint + next loop, glint-rides-tube, and Reduce Motion still (no glint,
tube at rest, star hidden). build-for-testing succeeded; expected values checked against the live spec with
a code snippet. Tests not run here (Terminal command below).

Chunk 3/3 done: screenshots of locationFailed.denied (iPhone 18 Pro previews default/AX1/AX5, SE 3 simulator
via -screenState) and fixed-time motion frames (rest, hold, wobble at max tilt, star peak) in
`.agent-reports/5.10a-telescope/`, with findings.md. Heights match the other causes; star clears crescent and tube.

Next: Tessa runs the tests below, then a phone check of the telescope motion.

Test (Tessa, Terminal):
  xcodebuild test -project moonbeam-app/moonbeam-app.xcodeproj -scheme moonbeam-app \
    -destination 'platform=iOS Simulator,name=iPhone 17' \
    -only-testing:moonbeam-appTests/IllustrationSpecTests \
    -only-testing:moonbeam-appTests/IllustrationMotionTests

---

# 5.10a.3 compass entrance — 2026-10-12

Done (one commit, not pushed): one compass entrance for every reload (launch, place change, date step,
foreground, late heading/location, failure recovery, back on screen). Root cause of the launch bug: the
low-accuracy fade lerped each mark's position through the centre as the first heading arrived. Dial now turns
as one piece (animatable settle offset, no implicit position animation); readout held until settled; Reduce
Motion fades in aligned. §12.4.1: readout fades out for the lock pill, Now pulse until Now is locked, readout
14 pt closer (not half; see findings). Build-for-testing succeeded in Xcode.

Next (Tessa, Terminal):
  xcodebuild test -project moonbeam-app/moonbeam-app.xcodeproj -scheme moonbeam-app \
    -destination 'platform=iOS Simulator,name=iPhone 17' \
    -only-testing:moonbeam-appTests/CompassEntranceTests \
    -only-testing:moonbeam-appTests/CompassEntranceFrameTests \
    -only-testing:moonbeam-appTests/CompassViewModelTests
then the full suite (same command without -only-testing). Then a phone check of launch, foreground, date
step and Use my location.

Blocked: tests and the phone check (agent environment can't run them). Findings and flags:
`.agent-reports/5.10a.3/compass-entrance-findings.md`.

---

# Guidance mock alignment follow-up — 2026-10-12

Removed standard-size hidden detail reservation beneath the bearing, tightening the gap above guidance and shrinking the highlighted tile. Added the mock’s amber bullet with a 6 pt text gap; VoiceOver reads only the message. Longer actual text can grow naturally, so height tests now permit explanatory copy to grow the card. Build-for-testing and 11 card-height/rise-set checks passed. SE locked-on-Moon screenshot reviewed: `.agent-reports/5.11.3/se-mock-spacing.png`. Phone confirmation pending.

---

# Guidance bottom spacing follow-up — 2026-10-12

Removed the second reserved guidance line after phone review. Short messages now use one line plus normal card bottom padding. Longer messages still wrap naturally. Build-for-testing succeeded; all 5 card-height tests passed. Default-size SE preview confirms tighter bottom space. Accessibility sizes retain the two-line reservation.

---

# 5.11.3 today guidance — 2026-10-12

Implemented today-only guidance beneath the card columns. Revised messages remove fists and use full direction names; “Rises after midnight” replaces vague return wording in the guidance. Missing-event explanations have priority, then after-midnight rise, exact new/full phase, ordinary altitude/next rise. Event claims are conditional on actual dates, in the selected city’s zone. No guidance on other dates; empty slot retained. Two scaled lines reserve room for complete copy on small screens; AX can wrap further. No new dependencies or Vendor edits.

Build-for-testing passed. Full run: 765 tests with one stale RiseSetLayoutTests expectation left over from 5.11.2 (bearing expected without altitude). Corrected that expectation; final guidance/compass/card-height/rise-set run passed. Daily phase/next-set context is cached; guidance refreshes for hidden compasses without starting heading or location sensors.

Default-text iPhone 17 and SE reviews: ordinary up, next rise, after-midnight rise and other-date empty slot have no guidance truncation. Evidence here: `.agent-reports/5.11.3/`. AX guidance is present in the accessibility tree; complete scrolled visual review could not be obtained (Device Hub scroll action failed). Existing AX sentence/header issues remain 5.5. SE text restored to default.

Phone review: check the new line’s spacing, direction wording, and date stepping; compare today against another date; check wrapping at your preferred larger text size. These changes remain in the working tree, with earlier uncommitted alignment/document changes preserved. No upload or release archive performed.

---

# 5.11.1 bearing alignment follow-up — 2026-10-12

Fixed the Up now gap reported on the phone: middle-column detail uses top alignment within its reserved space; title uses first-baseline alignment. Build-for-testing and existing MoonCardHeightTests / RiseSetLayoutTests succeeded. Phone visual confirmation remains pending.

---

# Step 5.11.2 moon altitude — 2026-10-12

Implemented and committed as `75cba2c`. The live astronomy position now carries geometric altitude through `MoonPosition` to the same compass refresh that updates bearing. Up now displays `266° W · 23° up`, rounded to whole degrees and clamped to at least `1° up` while the existing rise/set rule says the moon is up. Its VoiceOver label is exactly “Moon up now, west, 266 degrees, 23 degrees above the horizon.” Number changes have no numeric transition; the existing large-text fallback remains vertically flexible so the added altitude is not truncated. 5.11.3 and 5.5 remain deferred.

Final Xcode build-for-testing succeeded in 6.582 s. The focused altitude/service/position-update/spoken-label/layout run passed 19/19; a final renamed-test smoke run passed 3/3. iPhone 17 and iPhone SE (3rd generation) simulator reviews passed at default and XXXL text. At default size, `266° W · 23° up` shares the exact baseline row with `last night` and `304° NW`; at XXXL the existing full-width status row kept the entire phrase visible without clipping or overlap. Both simulator sessions were closed.

---

# Step 5.11.1 moon states — 2026-10-12

Implemented and committed as `810bc6e`. Today always has the existing card’s middle column: Up now, Not up yet with a minute-updated countdown, or Set for today with the confirmed “Back late tonight, [time]” wording. The up state uses this pass’s rise/set and says “last night” for a prior-day rise; other dates stay two-column. The card continues to consume the compass model’s existing `isUp` result. Altitude, edge-case voice copy, and broader accessibility reflow remain deferred.

Final Xcode build-for-testing succeeded in 6.739 s. The focused rise/set, midnight, countdown, layout, card-height, and compass-tick run passed 39/39. At default text size, iPhone 17 and iPhone SE (3rd generation) simulator reviews found no overlap, clipping, or truncation in Up now, Not up yet, or Set for today; accessibility labels exposed the intended state and active-pass times. Physical-phone review remains for Tessa.

---

# TestFlight build 9 preparation — 2026-10-12

Done: changed app Debug/Release to 0.1 (9); fresh signed Release archive succeeded; bundle contents and strict signature verified. Notes: docs/TESTFLIGHT-BUILD-9.md. Archive: build/releases/Moonbeam-0.1-build-9.xcarchive. Latest app-code suite remains 757 tests / 59 suites passing; version-only change requires no new behavioral tests.

Committed release prep: `d9eba76`. Xcode Organizer visibly confirms the fresh 0.1 (9) archive and it is selected, ready for Distribute App.

Next: distribute the fresh 0.1 (9) archive to TestFlight and paste tester notes. Upload and Apple acceptance pending. Old October 12 Organizer archives are 1.0 (8). No PTY/CoreSimulator errors. Broader deferred reviews remain documented.

---

# Simulator review and handoff correction — October 12, 2026

Simulator execution is authorized. Real boot/install/launch/capture works. Automated visual review covers paired iPhone 17 destinations, light system appearance (app remains forced dark), iPhone 17 AX3, SE default/AX3, and normal/Reduce Motion continuous recovery. Native UI checked telescope search/location row and No fix search/cancel.

**Found and fixed:** outgoing loader moon briefly overlapped incoming failure headline. Text/actions now wait for the existing loader fade only after a loader; direct blocked entrance timing is preserved. Build-for-testing passed; after-recordings checked at 10 fps show no moon/headline overlap. Post-fix full suite passed in the agent’s simulator run: **757 tests in 59 suites, 115.934 seconds, TEST EXECUTE SUCCEEDED**. No pseudo-terminal or CoreSimulator errors. Run used `test-without-building` with parallel testing disabled; no further Terminal run is needed for this change. Existing SE AX scrolling remains deferred.

Handoff fix committed as `ca1b6b3`. Repeatable capture/test automation and the consolidated evidence report committed as `f69ff6a`. Working tree verified clean before this final report update; no push/upload.

Tessa’s phone review (2026-10-12): First ask → Never returned to the telescope; telescope → While Using returned successfully to main with a location; restoring connectivity via Control Center recovered successfully; moon flight/haptic felt successful. Services-off Open Settings reached the app’s Settings page, as designed. Following the chip’s Back → Privacy & Security → Location Services path was not reported; no new routing bug established.

Details and local artifact paths: `docs/STEP-5.10a-SIMULATOR-REVIEW.md`. The prioritized phone results are recorded; broader deferred review remains open. Reduce Motion, appearance and text size were restored.

---

# 5.10a Consolidation Chunk 3 (2026-10-12)

## Result

Tessa’s post-Chunk-3 full-suite Terminal run reported **TEST EXECUTE SUCCEEDED** on 2026-10-12. Result bundle: `/tmp/mb-dd/Logs/Test/Test-moonbeam-app-2026.10.12_09-17-41--0700.xcresult`. Test count and duration were not supplied. Device/visual reviews remain pending.

The §2 destination table and §3 entry/recovery contract now match the implementation and deterministic coverage, with the 2b/2c amendments treated as authoritative. The only shipped stale copy found was the saved-city failure skeleton's “Try again” instruction; it now derives the shared No fix headline/body. The four unused `LocationIssue` cause cases were retained. No offline Search instead behavior was added to the compass dialog, and Restricted's offline variant remains deferred.

The known First ask → Never in Settings → return case already worked: `sceneDidBecomeActive()` refreshes authorization, `loaderDidBecomeActive` maps `.denied` to `.permissionDenied`, and the telescope replaces First ask immediately. `forgetThenNeverIsTelescope` directly covers the transition, including zero location requests. No fix was necessary.

Coverage added or strengthened:

- all four causes pair the same launch and explicit destination/copy;
- actual search-sheet row → dismissal covers denied, Services off, and authorized No fix; Restricted hides that row (existing coverage);
- First ask → Settings → each blocked cause, including Never, switches without a tap, prompt, request, or additional wait; repeated activation keeps guidance;
- search cancel and city pick now cover all four causes, retaining origin on cancel and using city load-in rather than GPS Aha on pick;
- the saved-city skeleton cannot regress to the removed Try again wording.

Codex independently compiled the expanded tests with build-for-testing: **TEST BUILD SUCCEEDED**, with no pseudo-terminal or CoreSimulator errors. No new screenshots or continuous captures were made. Existing Chunk 2c Services-off dialog still was visually inspected; it fits, but it does not establish paired screens or motion.

Build-for-testing is the only build action used. It passed before documentation (13.382 seconds) and after all final matrix/doc changes (4.480 seconds, no errors). Tests were not run by the agent; Tessa's pre-Chunk-3 Chunk 2c suite passed twice (754 tests / 59 suites, 36.440 s and 37.632 s).

## Physical-device review

1. Services off: at launch and from both explicit Use my location routes, online and offline, verify the map screen. Open Settings must land on the app page; follow the chip's Back → Privacy & Security → Location Services route.
2. Restricted: verify the locked-map screen and that Search for a city is the only action when search is available. Offline with no recents intentionally has no action even though the body mentions search.
3. Saved city + Never, Services off, and offline/failing detection: the city remains usable; no full-screen failure; compass hint/hidden state is correct.
4. Main Use my location with Never, Services off, Restricted, and authorized/offline, and the search-sheet row with Never, Services off, and authorized/offline: matching illustrated destination, no acquisition Location Off dialog. Restricted must hide the search-sheet row.
5. Compass-only Turn On Location: verify the compact dialog's current headline/path, Open Settings behavior, and that the selected city is preserved. Do not expect an offline Search instead change in this pass.
6. Telescope → Open Settings → While Using → return: exactly one automatic fix, Aha, and flight into the card. Repeat offline: it should end at No fix.
7. No fix recovery: dismiss Control Center after restoring connectivity (inactive → active) and verify one loader/retry only; also background/return. A second miss must return to the same screen.
8. Unanswered prompt: First ask → Use my location → background without answering; it stays First ask and never fabricates No fix.
9. Real onboarding on a fresh install: Don't Allow → That’s okay → Got it → standard destination; separately verify Search for a city instead.
10. Offline recent: with recents, pick one successfully; after an explicit offline miss, the search action remains available. With no recents it remains hidden and keeps its slot.
11. Visual/accessibility: iPhone 17 default in light/dark, SE 3, large text, and Reduce Motion. Compare paired launch/main cause screens and watch continuous entrance/recovery for old-card flashes, loader/headline overlap, stagger, and illustration stopping after background/dismissal.
12. First ask → set Never in Settings → return: verify the telescope replaces First ask automatically, without tapping. Also verify Never set before a no-saved-city launch opens the telescope directly.
13. Saved-city failure skeleton: if visible during a failing replacement, confirm it uses the cellular/Wi-Fi No fix wording and never says Try again.

Still explicitly deferred: full accessibility redesign; existing SE 3 AX2/AX3 scrolling; Restricted's accessibility-visible reserved secondary control; continuous motion proof beyond deterministic timing/layout tests.

## Contract audit and Terminal handoff

Source audit found no routing mismatch in §3. Coverage references below are deterministic tests; compilation passed, Tessa’s post-Chunk-3 full-suite execution succeeded (result above).

| §3 row | Coverage / source path |
|---|---|
| 1 known blocked launch | `blockedLaunchOpensFailureScreen`, `neverThenForgetIsTelescope`; `start` skips the searching minimum |
| 2 failed authorized launch | `noFix(error:)`, `timeoutIsNoFix`, `withdrawnMidFix`; `showFailureScreen(afterSearch:)` holds the minimum |
| 3 explicit blocked | `launchAndExplicitMatch`, `searchRowBlockedDestinations`, restricted row-hidden tests; no acquisition dialog |
| 4 explicit not determined | `searchRowFromFirstAsk`, `firstAskUnanswered`, `promptRefused`; prompt only on tap |
| 5 automatic No fix retry | `foregroundRetryRecovers`, `foregroundRetryFailsAgain`, `foregroundRetryDoesNotStack`; loader/Aha or same failure |
| 6 Settings newly authorized | `backFromSettingsAllowed`, `backFromSettingsAllowedThenMiss`, `backFromSettingsRecovers`; one fix |
| 7 unchanged blocked | `backFromSettingsStillOff`; no request |
| 8 changed blocked | `backFromSettingsDifferentReason`, `firstAskThenOffInSettings`; matching art/cause |
| 9 not determined (2b override) | `askNextTimeGoesToFirstAsk`, `servicesOnGoesToFirstAsk`; immediate invitation, no automatic prompt |
| 10 authorized No fix activation (2b override) | `foregroundRetryDoesNotStack`, `lookAgainDoesNotStack`; active after inactive/background uses same path |
| 11 First ask primary | `firstAskAllow`, `firstAskDeny`, `firstAskUnanswered`, `firstAskAllowThenMiss` |
| 12 city search | all-cause `searchThenCancel` / `searchThenPick`, `restrictedLaunchSearchHasNoRow`; existing offline-recents and search-error tests |

§2: all four paired launch/main causes now share `LocationFailureView`, copy/art/actions/path definitions; No fix included. Shared copy/action/chip tests, `SearchActionOfflineTests`, and existing layout/motion suites cover default positions, large-text fallback, Reduce Motion and animation lifecycle. Runtime paired light/dark screenshots and continuous observation remain device review, not completed visual evidence.

Concurrency, saved-city fallback, quiet compass failures and onboarding remain covered by `pickSupersedesFailure`, `foregroundRetryDoesNotCancelUseMyLocation`, `savedPlaceWins`, `savedPlaceWinsOverNoFix`, `LocationViewModelCompassTests`, `SearchSheetViewModelTests` and onboarding suites. Four unused LocationIssue causes remain; offline compass Search instead and Restricted variants were not changed.

Run in Terminal (full suite; agent did not execute this):

```sh
xcodebuild test-without-building -project moonbeam-app/moonbeam-app.xcodeproj -scheme moonbeam-app \
  -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/mb-dd
```

Implementation and document reconciliation are committed. Full test execution succeeded in Tessa’s Terminal; the 13 device checks above remain pending. Concurrent edits were observed during the handoff and retained; the final report reflects the resulting shared checkout.

---

# Consolidation Chunk 2c: offline search, copy, two checks (done)

Updated October 11, 2026. Step doc: `docs/STEP-5.10a-CHUNK-2C-OFFLINE-AND-COPY.md`. One commit per item; tests are run by Tessa outside the agent.

- **Item 1 done: copy.**
  - The link is now "Search for a city instead" everywhere (constant renamed `searchInsteadTitle`).
  - Permission off / Restricted headline: "Can’t see / your location".
  - `AppInfo.name` stays in the chip and First ask.
  - Build-for-testing succeeds; tests not run.
- **Item 2 done: search actions hide offline with no recents.**
  - Covers the link on the four causes and First ask, and Restricted's button.
  - `NWPathMonitor` behind `ConnectivityService`, with a fake. Watched only while a failure screen or First ask is up.
  - A hidden control keeps its room, isn't tappable and is hidden from VoiceOver. Fades with opacity only.
  - Open Settings and Use my location are unchanged.
  - Known oddity recorded: Restricted offline with no recents has no action.
  - Build-for-testing succeeds; tests not run.
- **Item 3 done: two checks, no bug found, tests added.**
  - 3a: not determined never tries a fix, so the cat means an authorized state (an Allow Once still active).
  - 3b: both orders traced and tested.
    - Order 1 (Never, then Forget) goes straight to the telescope.
    - Order 2 (First ask up, then Never, then back) shows First ask, then the telescope, which is expected.
    - If Tessa confirms order 1, suspect CoreLocation's first status read at relaunch (needs a device trace).
  - Build-for-testing succeeds; tests not run.
- **Item 4 done: Services off chip** is now "Back to Settings › Privacy & Security › / Location Services".
  - VoiceOver: "Back to Settings, Privacy & Security, Location Services".
  - The compass dialog shows it on one bold line.
  - Preview renders at the default size fit: `.agent-reports/5.10a-chunk2c/` (local).
  - Open Settings stays; no `App-Prefs:` URL.
- **Tests: none run by the agent.** Commands below.
- **Next:** Tessa runs the tests and tells which order she tested 3b in. Chunk 3 not started; Tessa's 11-case device checklist (2c doc) goes into its "needs device review" list.

**Focused:**

```
xcodebuild test-without-building -project moonbeam-app/moonbeam-app.xcodeproj -scheme moonbeam-app \
  -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/mb-dd \
  -only-testing:moonbeam-appTests/SearchActionOfflineTests -only-testing:moonbeam-appTests/LoaderFlowTests \
  -only-testing:moonbeam-appTests/LocationLoaderStepTests -only-testing:moonbeam-appTests/LocationFailureTests \
  -only-testing:moonbeam-appTests/LocationFailureWiringTests -only-testing:moonbeam-appTests/LocationFailureScreenTests \
  -only-testing:moonbeam-appTests/LocationViewModelTests -only-testing:moonbeam-appTests/OnboardingMainScreenTests \
  -only-testing:moonbeam-appTests/LocationViewModelCompassTests -only-testing:moonbeam-appTests/LaunchLoaderTests
```

**Full suite:** the same without the `-only-testing` lines. Paste back the `Test run with N tests in M suites …` line, `TEST EXECUTE SUCCEEDED/FAILED`, and any `✘` lines.

---

# Consolidation Chunk 2b: device-test fixes (done; item 3 reverted)

Updated October 10, 2026. Step doc: `docs/STEP-5.10a-CHUNK-2B-DEVICE-FIXES.md`. One commit per item; tests are run by Tessa outside the agent.

- **Item 1 done: No fix has no button.**
  - "Enter a city instead" is the only action; the 56 pt primary slot is kept and hidden from VoiceOver.
  - New body: "Check your cellular or Wi-Fi / connection. We’ll look again / when you come back."
  - Back in the app with access (background or inactive, so Control Center too), No fix runs one search: loader → Aha, or the same screen after the 1.2 s minimum. It doesn't stack.
  - Removed as unreachable: `.tryAgain`, the "Try again" title, `onTryAgain`, `tryAgainFromFailureScreen()`.
  - Build-for-testing succeeds; tests not run.
- **Item 2 done: a Settings return as not determined goes to First ask** (at launch and after explicit requests), with no automatic prompt.
  - Tapping Use my location prompts. No telescope loop.
  - Permission chip is now "Settings › Moon Signal › / Location".
  - Fixed after review: First ask now comes in at once on that return, with no searching label or 1.2 s wait (`LocationLoader.presentMessage`).
  - Build-for-testing succeeds; tests not run.
- **Item 3 reverted (Tessa, 2026-10-10):** the moon and "Finding your location…" stay vertically centred as before (moon about 354–494 pt, headline about 514 pt on iPhone 17). Matching the illustrated screens' vertical layout is dropped for now. Reverted `aa94da3` (see below).
- **Item 4 done:** the crescents in permission off, services off and restricted are now lit on the right.
  - Only the moon group is mirrored about x 200, via a transform. The slicer was re-run; only the six moon slices changed.
  - Pivots moved (150, 212) → (250, 212). The permission-off star moved (272, 122) → (128, 122) so it clears the crescent (Tessa).
  - Before/after at the default size, uncropped: `.agent-reports/5.10a-chunk2b/crescent/*-before-after.png` (committed), with the single images alongside (local).
- **Item 2 fix:** First ask on a not-determined return comes in at once, with no searching label (`9734eaa`).
- **Item 3 reverted** (`ad3f292`). Code is identical to `a15d2c7`; the preview measures the moon at 354.7–493.6 pt.
- **Tests: none run by the agent.** Commands below.
- **Next:** Tessa runs the tests and decides on item 4. Chunk 3 not started.

**Focused:**

```
xcodebuild test-without-building -project moonbeam-app/moonbeam-app.xcodeproj -scheme moonbeam-app \
  -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/mb-dd \
  -only-testing:moonbeam-appTests/LoaderFlowTests -only-testing:moonbeam-appTests/LocationLoaderStepTests \
  -only-testing:moonbeam-appTests/LocationFailureTests -only-testing:moonbeam-appTests/LocationFailureWiringTests \
  -only-testing:moonbeam-appTests/LocationFailureScreenTests -only-testing:moonbeam-appTests/LocationViewModelTests \
  -only-testing:moonbeam-appTests/OnboardingMainScreenTests -only-testing:moonbeam-appTests/LocationViewModelCompassTests \
  -only-testing:moonbeam-appTests/PlaceSkeletonTests -only-testing:moonbeam-appTests/LaunchLoaderTests \
  -only-testing:moonbeam-appTests/FailureLoadInTests
```

**Full suite:** the same without the `-only-testing` lines. Paste back the `Test run with N tests in M suites …` line, `TEST EXECUTE SUCCEEDED/FAILED`, and any `✘` lines.

---

# Consolidation Chunk 2: unified destinations and recovery

Updated October 10, 2026.

- **Done:**
  - **Launch, no saved city:** First ask keeps the stopped moon. Denied, services off and restricted open their illustrated failure screen straight from the neutral frame, with no searching. A failed authorized search shows the searching moon for at least `minimumSearchBeforeMessage` (1.2 s), then hands off to No fix the same way as Chunk 6.
  - **Recovery:** First ask's Don't Allow, a First ask → Allow that misses, a foreground on First ask with access turned off, and the search row over First ask all land on the same screens. Try again and Settings recovery (newly authorized → one fix → Aha; another miss → the same screen) now also work from launch-origin screens.
  - **Location Off dialog:** compass-only now; no acquisition route opens it.
  - **Copy:** launch causes show the Settings chip and restricted's set lines (`LocationIssue.copy == LocationFailure.copy`).
  - **Tessa's call (§3 row 9):** a return from Settings as "not determined" keeps the guidance in both contexts.
  - **Found and fixed:** the search row tapped on a failure screen cleared it before the sheet had closed, so the empty main screen flashed underneath. With no place on screen, the replacement now starts after the dismiss.
  - **DEBUG:** `messageDenied/ServicesOff/Restricted/NoFix` show the launch failure screens. `messageDenied`/`messageServicesOff` grant access on a background trip, like `locationFailed.*`. `recoveryAha` uses No fix's Try again. `messageFirstAsk` is unchanged.
- **Build:** build-for-testing succeeds after each of the five steps.
- **Tests: not run yet.** The agent can't run `xcodebuild test` here. Commands for Tessa are below.
- **Coverage by §3 row (automated, state-level):**
  - 1 blocked launch: `blockedLaunchOpensFailureScreen`, `launchOpensFailureScreen`, `declinedShowsEmptyState`
  - 2 failed launch search: `noFix(error:)`, `launchNoSavedPlaceFixFails`
  - 3 explicit while blocked: `blockedStatesOpenTheirFailureScreen`, `launchAndExplicitMatch`, `searchRowWhileDenied`, `searchRowFromFirstAskWhileOff`, `searchRowKeepsFailureScreenUntilDismissed`
  - 4 not determined: `searchRowFromFirstAsk`, `notDeterminedRefusedDoesNothingMore`, `firstAskUnanswered`
  - 5 Try again: `tryAgainSucceeds`, `tryAgainFails`, `tryAgainDoesNotStack`, Aha tests
  - 6 Settings granted: `backFromSettingsAllowed`, `backFromSettingsAllowedThenMiss`, `foregroundWithNewPermissionFetches`
  - 7 unchanged: `backFromSettingsStillOff`; 8 other cause: `backFromSettingsOtherCause`, `firstAskThenOffInSettings`; 9 not determined: `servicesOnKeepsGuidance`; 10 No fix foreground: `noFixWaitsForTryAgain`
  - 11 First ask: `firstAskAllow`, `firstAskDeny`, `firstAskAllowThenMiss`, `ahaAfterPrompt`
  - 12 city search: `searchThenPick`, `searchThenCancel`, `restrictedSearches`, `restrictedLaunchSearchHasNoRow`, `pickSupersedesFailure`
- **Not covered automatically:**
  - Anything visual: the neutral-frame → illustration entrance at launch, the loader → illustration crossfade, no-flash under the closing sheet.
  - The real Settings app. An unanswered prompt from the search row on a ready screen (code unchanged).
  - The DEBUG routes themselves. No screenshots or recordings this chunk.
- **Flagged, not changed:**
  - LOADER.md §10.3 (cause messages on the moon) and LOCATION-STATE-INVENTORY.md §2–4 (launch messages, chip omission, "Location is off for Moon Signal" dialog headline, dialog from the launch search row) no longer match the code. The plan gives that reconciliation to Chunk 3.
  - `LocationIssue`'s four cause cases no longer reach the loader. Pruning them would be a model change, so it needs Tessa's go-ahead.
- **Next:** Tessa runs the tests; then Consolidation Chunk 3.

**Focused (location flow, failure, recovery, search, compass):**

```
xcodebuild test-without-building -project moonbeam-app/moonbeam-app.xcodeproj -scheme moonbeam-app \
  -destination 'platform=iOS Simulator,name=iPhone 17' -derivedDataPath /tmp/mb-dd \
  -only-testing:moonbeam-appTests/LoaderFlowTests -only-testing:moonbeam-appTests/LocationLoaderStepTests \
  -only-testing:moonbeam-appTests/LocationFailureTests -only-testing:moonbeam-appTests/LocationFailureWiringTests \
  -only-testing:moonbeam-appTests/LocationFailureScreenTests -only-testing:moonbeam-appTests/LocationViewModelTests \
  -only-testing:moonbeam-appTests/OnboardingMainScreenTests -only-testing:moonbeam-appTests/LocationViewModelCompassTests \
  -only-testing:moonbeam-appTests/PlaceSkeletonTests -only-testing:moonbeam-appTests/LaunchLoaderTests \
  -only-testing:moonbeam-appTests/FailureLoadInTests -only-testing:moonbeam-appTests/SearchSheetViewModelTests
```

**Full suite:** the same command without the `-only-testing` lines. Paste back the `Test run with N tests in M suites …` line, `TEST EXECUTE SUCCEEDED/FAILED`, and any `✘` lines with their `Expectation failed` text.

---

# Consolidation Chunk 1: shared cause definitions

Updated October 10, 2026.

- **Done:** the launch message (`LocationIssue`) and the Location Off dialog now take their words and actions from `LocationFailure`, so they can't drift from the failure screens.
  - **Shared:** for denied, services off, restricted and no fix, the message's headline, headline lines, body, body lines, primary action, primary title, and the "Enter a city instead" link and whether it shows. The dialog's headline, body, Settings path and primary button title. `LocationOffVariant.failure` maps each variant to its cause, and `offersSettings` is worked out from the cause's primary action.
  - **Kept separate:** First ask (an invitation, not a cause). The dialog's "Search instead". Until Chunk 2: no path chip under the moon, and restricted's body still wraps naturally there.
  - **Visible change:** the dialog's headline is now the cause's (was "Location is off for Moonbeam"). The Settings path shows as **one bold line** (e.g. "Settings › Moonbeam › Location › While Using the App") instead of bold text inside a sentence.
- **Remaining duplication:** `MoonCardSkeleton.failedText` (the saved-place card line, separate on purpose), onboarding copy, and search-sheet strings.
- **Tests:** new `causeMessagesShareFailureCopy`, `firstAskIsNotACause` and `dialogVariantsShareCauses`. The agent's `build-for-testing` succeeds. **Tessa ran the tests outside the agent, in Terminal:** focused tests and the full suite pass: 733 tests / 58 suites pass, TEST EXECUTE SUCCEEDED (36.2 s), including the three new tests. 733 vs the 1095/1099 reported by Chunks 5 and 6 is a counting difference, not missing suites: `moonbeam-appTests` (the scheme's only test target) has exactly 733 `@Test` functions in 58 `@Suite`s. Swift Testing's CLI summary counts each parameterized test once, while the earlier Xcode runs counted every argument case (same split as CLAUDE.md's "622 tests / 923 cases"). Expected cases now: 1099 + 8 new = 1107 (not measured). The agent can't run `xcodebuild test` here: the runner can't open a pseudo-terminal ("Pseudo Terminal Setup Error", EPERM) and hangs in `simctl diagnose`. This also caused the 20:06 stall.
- **Next:** stop for review, then Consolidation Chunk 2.

---


# Build 5.10a Chunk 6: failure entrance and recovery handoff

Updated October 10, 2026.

- **Done:** the four location-failure screens now enter through one ordered handoff: illustration, headline, body, optional Settings path, primary action, secondary action.
  - Every block reuses `ContentLoadIn.duration` (0.3 s), `stagger` (0.15 s), `rise` (8 pt), and its ease-out curve.
  - Reduce Motion keeps the order and opacity fades but reuses `ContentLoadIn.startOffset(reduceMotion:)` to remove the rise.
- **Searching failures:** the old screen is removed in the same turn, the loader reuses `LocationLoader.minimumSearchBeforeMessage` (1.2 s), and its removal uses `ContentLoadIn.duration` while the illustration crossfades in. This removes the empty sentence/card flash, fast-loader flash, and loader-over-headline return seen in the Chunk 3 recordings.
- **Instant failures:** denied, services off, and restricted go from a neutral frame directly into the ordered failure entrance; no loader fade is scheduled.
- **Recovery:** Try again and Settings return still remove failure content immediately and resume the existing loader/Aha flow. A second miss observes the same minimum before returning to failure.
- **Preserved:** Chunk 5 illustration motion/lifecycle behavior and existing accessibility behavior, including Restricted's hidden/disabled secondary control. Additional accessibility work remains deferred.
- **Tests/build:** build-for-testing succeeds; focused Chunk 6 motion/wiring run 6/6; regression reruns pass; full suite **1099/1099**.
- **Device check:** iPhone 17 simulator at default 402 × 874 sizing; all four states settled cleanly, instant paths showed no loader, No fix recovery sampled loader-only then headline-only frames with no overlap, and city-search actions worked. Evidence: `.agent-reports/5.10a-chunk6/recordings/README.md` plus eight PNGs.
- **Recording limitation:** true continuous capture was unavailable. `simctl recordVideo` could not reach CoreSimulatorService (`connection invalid/refused`; `simdiskimaged` unavailable), so no video was fabricated.
- **Next:** stop for review.

---

# Build 5.10a Chunk 5: location failure illustration motion

Updated October 10, 2026.

- **Done:** all four failure illustrations run the approved “Playful beats” motion at the specified 0.85× timings:
  - No fix: moon ring, head, question mark and tail.
  - Permission off: breathing moon, telescope and star.
  - Services off: breathing moon, floating map, travelling spark and waypoint glow.
  - Restricted: breathing moon, travelling/bouncing spark, waypoint glow and lock shake.
- `LocationIllustration` creates its `TimelineView(.animation)` only while the artwork is visible and the scene is active.
  - Background, inactive and dismissed states select static artwork, so no timeline remains running.
  - Reduce Motion takes the same static branch—there is no paused or hidden `TimelineView`; the spark/star are hidden and the question mark is shown at rest.
- Motion values and formulas live in `IllustrationSpec`, `IllustrationKeyframes`, `IllustrationMotion` and `IllustrationSpark`; views only render sampled poses.
- **Tests:** seven Chunk 5 tests cover exact keyframe stops, linear ring sampling, still poses, smoothstep, spark bounce/fade, lock-shake cutoff, and the no-timeline lifecycle policy. Build-for-testing succeeds; full suite **1095/1095**.
- **Recordings:** `.agent-reports/5.10a-chunk5/recordings/` has all four default-size iPhone 17 clips, their 40 source frames, contact sheets and README.
  - Direct `simctl recordVideo` and macOS capture could not reach CoreSimulatorService in the managed environment, so the H.264 clips are reconstructed from sequential full-resolution Xcode device captures (402 × 874, 10 frames / 9.09 s each).
  - All four show distinct motion with no overlap, truncation, clipping, crash or unexpected exit. A denied-state Home/return check reached `RunningInBackground`, then `Running`, cleanly.
- **Next:** Chunk 6.

---

# Fix: foreground retry race

Updated October 10, 2026. Commit `3f49365`.

- The quiet detection retry now skips while Use my location is pending.
- The regression test fails without the guard and passes with it.
- 1088/1088.
- **Next:** Chunk 5.

---

# Build 5.10a Chunk 4: illustrations as layers

Updated October 10, 2026. Commit `93aa83b`.

- **Done:**
  - `scripts/slice_illustrations.py` cuts the 4 failure SVGs into 19 slices, written to `Illustrations.xcassets`.
  - `IllustrationSpec` holds the layers, the parts each moves with, and the pivots.
  - `LocationIllustration` stacks the layers.
  - The D2 stills are removed from the app catalog.
- **Import:**
  - All 19 imported cleanly as SVG (vector + @3x), with no actool warnings.
  - No PDF or PNG fallback was needed.
- **Check:** the layered art matches the old stills on screen, max 2/255 per pixel, 0 px > 8, for all four causes. Files: `.agent-reports/5.10a-chunk4/before|after/`, `before_after_art.png`.
- **Runs:** 1087/1087.
- **Found (not fixed):**
  - A foreground's quiet detection retry can cancel Use my location. The result is no failure screen, just "a city" plus the old failure card; it happened in 3 of 6 fixture launches.
  - A `!isReplacingPlace` guard fixed 8/8. I reverted it pending your call.
- **Next:** your call on that fix, then Chunk 5.

---

# 5.10a: small fixes from the recordings + docs

Updated October 10, 2026. Commits `1fb4cde`, `7911661`.

- **Done:**
  - The launch messages' link now reads "Enter a city instead".
  - No Use my location row when restricted. Tests updated.
  - Chunk 6 now owns the 4 recording findings (step doc).
  - The one-line tap-area bug is logged as pre-existing in DECISIONS.md.
- **Runs:** 1079 tests; the one failing test (it expected the row when restricted) was updated and passes.
- **Next:** Chunk 4.

---

# 5.10a Chunk 3 recordings for review

Updated October 10, 2026. Commit `52f7e1c` (DEBUG fixture only).

- **Done:** 7 videos plus `README.md` in `.agent-reports/5.10a-chunk3/recordings/`.
  - Real simulator: 01, 05, 07. DEBUG fixture: 02, 03, 04, 06.
  - Uncut originals are in `raw/`.
- **Fixture changes (DEBUG only):**
  - The denied and services-off kinds grant access when the app goes to the background.
  - noFix's Try again now succeeds.
  - New `locationFailed.noFixAgain` keeps failing.
- **Runs:** full suite **1076/1076**. The Xcode destination had been left on the T2 iPhone; switched back to iPhone 17.
- **Why you see the moon:** everything on the launch loader keeps it (no saved city plus a failure, Forget saved place, a fresh install, First ask), plus the recovery's own loader → Aha. The failure screen needs a saved city, then Use my location. Details in the README.
- **Flags:**
  - Open Settings landed on Settings' top level.
  - A ~0.5 s placeholder flash before the failure screen.
  - The loader fades over the failure text when it returns (04).
  - The moon message still says "Search for a city instead".
  - The search sheet offers Use my location while restricted.
  - The one-line Irvine sentence's token tap areas sit 23 pt high (tapping the place token opened the calendar).
- **Next:** your review, then Chunk 4.

---

# Build 5.10a Chunk 3: failure screen wired in

Updated October 10, 2026. Commit `fe8e23d`.

- **Done:** `LocationFailureView` replaces the main content while `failureScreen` is set, which is only once the screen is up. Launch failures keep the loader moon.
- **Asked first, your calls:** recovery runs loader → Aha; the Location Off dialog is dropped for the main Use my location.
- **Behaviour:**
  - **Back from Settings with access:** the failure screen goes at once; the loader appears with its entrance; one fix (a second foreground doesn't add one); Aha; the moon flies into the card as the screen loads in.
  - **Back from Settings, other cases:** still off keeps the screen; a different reason switches it; No fix waits for Try again.
  - **Try again (No fix):** the same loader → Aha. Another miss brings the failure screen back. A double tap starts only one fix.
  - **Enter a city / Search for a city:** search sheet, field focused; picking a city clears the failure and plays the §12 place-change load-in (`loadInGeneration` + card replay). The old place stays out.
- **Runs:** `LocationFailureWiringTests` 17 new; 2 old dialog tests updated to the new behaviour; full suite **1076/1076**.
- **Screens:** `.agent-reports/5.10a-chunk3/` shows the wired DEBUG states on iPhone 17. Taps weren't driven on screen; they're covered by unit tests.
- **Flags:**
  1. The doc says "whenever `locationFailure != nil`". I scoped it to the ready screen so launch messages keep the moon.
  2. Try again that fails fast flashes the loader, because there's no 1.2 s minimum here. That timing is Chunk 6's.
  3. The search sheet's Use my location row, opened from the failure screen, uses the §12 skeleton path, not loader → Aha.
  4. Back from Settings with "Ask Next Time" (not determined) keeps the failure screen; there's no First ask here.
  5. Fixed a DEBUG fixture race: No fix landed on the launch loader because Use my location fired before `start()` finished.
- **Next:** Chunk 4, plus your calls on SE 3 AX2/AX3 and flags 2–4.

---

# Build 5.10a Chunk 2b: failure screen at accessibility sizes

Updated October 10, 2026. Commit `69d4b96`.

- **Done:** your large-text rule.
  - At AX1+ the art drops to 96 pt; at AX4+ it's hidden if still needed.
  - The message scrolls only after that; the button is always visible.
  - Unit tests updated (31/31); full suite 1059/1059.
- **Shots:** `shots/se3_AX1_*`, `se3_AX5_*`, plus checks `se3_AX3_*` and `se3_AX2_{denied,noFix}`, with `sheet_se3_*.png`.
  - AX1: all four fully readable.
  - AX5: art hidden, headline whole, body scrolls.
- **Flags:**
  - SE 3 at AX2 (path chip) and AX3 (bodies) still scroll, so "fully readable at AX1–AX3" holds at AX1 only.
  - The step doc on disk didn't have the new rule or "Decisions from Chunk 2"; I added both from your prompt.
- **Next:** Chunk 3.

---

# Build 5.10a Chunk 2: location failure screen, still art

Updated October 10, 2026. Commit `a82c9c1`.

- **Done:** `LocationFailureView(failure:)` (Option D) and `LocationIllustration(kind:)` in front of the D2 stills (copied into `Assets.xcassets/LocationIllustrations`). Copy, chips, actions and art are all in `LocationFailure+Copy.swift`. DEBUG `-screenState locationFailed.<denied|servicesOff|noFix|restricted>`. Not wired into the app yet (Chunk 3).
- **Merge with the launch message screens (§10.3):** one message block, two layouts. `MessageText` (headline, body, chip) and `MessageActions` (56 pt primary, link, the hidden link's room kept) take a `MessageCopy`. `LoaderMessage` is rebuilt from them with its old 12 / 22 pt gaps, so the launch messages look the same. The failure screen uses the doc's 14 / 6 pt.
- **Defaults taken (my question didn't reach you):**
  1. First ask stays on the loader's moon message. The step doc has no failure cause, art or copy for it.
  2. The launch loader's four failure messages keep the moon until Chunks 3/6 wire the swap and its transition.
- **Alignment:** `LocationFailureLayout` fits the tallest of the four causes' messages, so art, headline and button sit at the same height on every cause. Fallback: art 240 → 160 pt, then copy 0.8×, then only the message scrolls. Unit-tested (iPhone 17 headline at 406 pt; SE 3 fallback order).
- **Runs:** `LocationFailureScreenTests` 28 new, targeted 107/107, full suite **1056/1056** (Xcode runner).
- **Screenshots:** `.agent-reports/5.10a-chunk2/shots/` (20 shots: iPhone 17 at default, AX1 and AX5; SE 3 at default and AX5), plus `sheet_*.png` contact sheets.
- **Flags:**
  - SE 3 at AX5: the doc's fallback leaves ~1.5 lines of visible message (it scrolls; nothing clipped). The link was truncating there; fixed.
  - Couldn't compare against the canvas board "Error states with the calico illustrations" (not in the repo).
  - The D2 stills are vector reconstructions (their README); the restricted lock and the permission-off telescope have no cat.
  - Committed `design/1.6-…` and `design/d2-luminous-calico/`; the zip inside d2 duplicates the folder (176 KB).
  - Stash dropped: its code was covered by Chunk 1; only its 5.10a.15 DECISIONS/LOADER notes weren't carried over.
- **Next:** Chunk 3 (wiring), after your calls on First ask, merge scope and SE AX5.

---

# Build 5.10a Chunk 1: location failure model

Updated October 10, 2026. Commit `ecb41f4`.

- **Done:** `LocationFailure` enum and `LocationViewModel.locationFailure`. No UI change except that a failed Use my location no longer leaves skeleton state behind.
- **Mapping:**

| Source | Failure |
|---|---|
| `denied` (launch, Use my location, Don't Allow at the prompt) | `.permissionDenied` |
| `servicesOff` | `.servicesOff` |
| `restricted` | `.restricted` |
| `authorized` / `notDetermined` | none |
| CoreLocation error, `locationUnavailable`, `couldNotIdentifyPlace` (offline geocode), 10 s timeout | `.noFix` (no wait) |
| `notAuthorized` mid-fix | re-read state: its failure, else `.noFix` |
| Launch with saved place, compass detection-only fix | never set |

- **Runs:** Xcode runner: `LocationFailureTests` + `PlaceSkeletonTests` + `LoaderFlowTests` 90/90; full suite **1028/1028**. CLI `xcodebuild test` fails to launch the runner here (sandbox "Pseudo Terminal Setup Error"), not a test failure.
- **Didn't fit cleanly:** none of the cases. Two judgement calls: a prompt left unanswered and the compass's detection-only fix set no failure.
- **Flags:**
  - `stash@{0}` (5.10a.15 WIP, token returns after a failed fix) overlaps Chunk 1. Drop it, or should I merge what's still useful? Backup: `.agent-reports/5.10a.15-wip-backup.patch`.
  - Until Chunk 3, the old failure line still shows in the card slot.
  - The still-open question (failure with a saved place on Use my location) follows the doc's assumption: failure screen, saved place not reopened.
  - LOADER.md §12.2 step 5 marked as superseded; DECISIONS.md entry added.
- **Next:** Chunk 2, the failure screen view with still art.

---

# Build 5.10a.14: the whole block rises as one unit

Updated October 9, 2026.

- **Done:** built and tested the uncommitted `.geometryGroup()` line in `ContentLoadIn`. The phase line and the rise/set area (inside `ViewThatFits`) should now rise with the rest of the card.
- **Runs:** each suite on its own with 1-minute limits: `ContentLoadInTests` 7/7, `PlaceSkeletonTests` 11/11, `PlaceChangeLayoutTests` 1/1. Full suite **991/991**. No stale processes; no stalls.
- **Flags:**
  - The modifier applies to every load-in block (sentence, compass, bottom bar), not just the card.
  - No test samples the inner children's positions.
  - Older items still open.
- **Next:** Tessa's device check.
- Findings: `.agent-reports/5.10a.14/findings.md`.

---

# Build 5.10a.13: two-layer card slot, ordinary card replay

Updated October 9, 2026.

- **Done:** built and tested the uncommitted 5.10a.13 change.
  - The card slot is two layers. The card layer loads in like a searched city's (8 pt, 0.4 s, +0.1 s) and always replays on landing.
  - The skeleton or failure layer sits on top and fades out over 0.2 s.
  - `RisingIn` and the custom landing constants are removed.
- **Fixes:**
  - The `PlaceChangeLayoutTests` harness mirrors the new layout (the only compile error).
  - `cardReplayOnlyWithoutSkeleton` became `cardReplaysOnEveryLanding`.
- **Runs:** `ContentLoadInTests` 7/7, `PlaceSkeletonTests` 11/11, `PlaceChangeLayoutTests` 1/1; full suite **991/991**.
- **Flags:**
  - A possible extra 0.2 s cross-fade on the card layer.
  - Older items still open.
- **Next:** Tessa's device check.
- Findings: `.agent-reports/5.10a.13/findings.md`.

---

# Build 5.10a.12: separate fade and rise curves

Updated October 9, 2026.

- **Done:** built and tested the uncommitted 5.10a.12 change. The card's fade (0.25 s ease-out) and its 24 pt rise (0.55 s ease-in-out) now run separately, both after +0.1 s, so the card is opaque while it's still travelling.
- **Runs:** each suite on its own with 1-minute limits: `ContentLoadInTests` 7/7, `PlaceSkeletonTests` 11/11, `PlaceChangeLayoutTests` 1/1. Full suite **991/991**. No stale processes; no stalls.
- **Flags:**
  - `cardLandingAnimation` is now only the ambient fallback.
  - The test name still says 16 pt.
  - Older items still open.
- **Next:** Tessa's device check.
- Findings: `.agent-reports/5.10a.12/findings.md`.

---

# Build 5.10a.11: skeleton out first, bigger card rise

Updated October 9, 2026.

- **Done:** built and tested the uncommitted 5.10a.11 constants. The skeleton exits in 0.1 s with no delay, so it's gone before the card moves; the card rises 24 pt (0.45 s, +0.1 s).
- **Runs:** each suite on its own with 1-minute limits: `ContentLoadInTests` 7/7, `PlaceSkeletonTests` 11/11, `PlaceChangeLayoutTests` 1/1. Full suite **991/991**. No stale processes; no stalls.
- **Flags:**
  - The `cardLandingOverSkeleton()` name still says 16 pt.
  - Its comment says both start on the delay.
  - Older items still open.
- **Next:** Tessa's device check.
- Findings: `.agent-reports/5.10a.11/findings.md`.

---

# Build 5.10a.10: card rises as one unit

Updated October 9, 2026.

- **Done:** built and tested the uncommitted 5.10a.10 change. The real card rises in as one unit (`RisingIn`: state-driven fade + 16 pt rise, 0.45 s, +0.1 s) instead of a transition that moved only the date line and arrows.
- **Runs:** each suite on its own with 1-minute limits: `ContentLoadInTests` 7/7, `PlaceSkeletonTests` 11/11, `PlaceChangeLayoutTests` 1/1. Full suite **991/991**.
- **Hang:** no stale processes; nothing stalled. Xcode's destination had to be switched back to iPhone 17.
- **Flags:**
  - `landsOverSkeleton` never resets (a card after a failure placeholder will rise).
  - Indentation of `.zIndex(2)`.
  - The rise is untested.
  - Older items still open.
- **Next:** Tessa's device check.
- Findings: `.agent-reports/5.10a.10/findings.md`.

---

# Build 5.10a.9: card rises above the skeleton

Updated October 9, 2026.

- **Done:** built and tested the uncommitted 5.10a.9 changes.
  - The real card sits above the skeleton and rises 16 pt (0.45 s, +0.1 s).
  - The skeleton exits in 0.25 s.
  - `replacementAnimation` is removed.
- **Tests:** no test assumed the old timings or the constant. Added `cardLandingOverSkeleton()` pinning the new values.
- **Runs:** `ContentLoadInTests` 7/7, `PlaceSkeletonTests` 11/11, `PlaceChangeLayoutTests` 1/1; full suite **991/991**.
- **Flags:**
  - `cardLandingAnimation`'s comment says it matches the replay (it doesn't now).
  - A stray blank line where `replacementAnimation` was.
  - Older items still open.
- **Next:** Tessa's device check.
- Findings: `.agent-reports/5.10a.9/findings.md`.

---

# Build 5.10a.8: one-frame swap when a replacement begins

Updated October 9, 2026.

- **Done:** built and tested the uncommitted 5.10a.8 changes. While a replacement is pending, the ambient fades are off and the transaction's animation is cleared, so the old card, city line and skeleton swap in one frame. The landing still animates.
- **New check:** `PlaceChangeLayoutTests` samples the card slot for old-card ink on every frame the skeleton shows, from the first drawn frame.
  - Proven: without 5.10a.8 it fails (2188 → 348 px over samples 1–4); with 5.10a.8 it passes.
- **Runs:** `PlaceSkeletonTests` 11/11; `PlaceChangeLayoutTests` 1/1; full suite **990/990**.
- **Flags:**
  - Stale threshold comments; literal 0.3 in `placeRevealFade`.
  - The DECISIONS.md entries sit at the bottom of the file.
  - No way into search after a failed My location.
  - The city line's hide isn't pixel-checked.
- **Next:** Tessa's device check.
- Findings: `.agent-reports/5.10a.8/findings.md`.

---

# Builds 5.10a.6 + 5.10a.7: cross-fade city line, instant old card, immediate skeleton

Updated October 9, 2026.

- **Done:** built and tested the uncommitted 5.10a.6 + 5.10a.7 changes.
  - City line: cross-fade only, with shorter timings (0.4 s; card +0.1 s; compass +0.25 s).
  - The whole card fades and rises in.
  - The replaced card and city line go in one frame (`.transaction(value:)`).
  - The skeleton shows at once and holds 350 ms; `placeSkeletonThreshold` is removed.
- **Tests:** updated to the new behaviour.
  - Skeleton at once; Use my location never replays the card block.
  - The minimum stub split, so no landed fix waits on a 30 s sleep.
  - `PlaceChangeLayoutTests:122` now checks the skeleton is in by the first sample.
  - `ContentLoadInTests` pins the new values.
- **Runs:** each suite on its own with 1-minute limits: 6/6, 11/11, 1/1. Full suite **990/990**. No hangs.
- **Flags:**
  - Three stale threshold comments in `LocationViewModel.swift`.
  - `placeRevealFade` is a literal 0.3.
  - The DECISIONS.md entries sit at the bottom of the file.
  - No way into search after a failed My location.
- **Next:** Tessa's device check.
- Findings: `.agent-reports/5.10a.6-7/findings.md`.

---

# Build 5.10a.5: place change polish

Updated October 9, 2026.

- **Done:** built and tested the uncommitted 5.10a.5 changes.
  - The replaced card vanishes at once.
  - The city line hides at once and reveals once, with no text cross-fade.
  - The card's frame stays and only its content fades and rises into the skeleton.
- **Build:** compiled first time; no code or test fixes needed.
- **Tests:** each suite ran separately with 1-minute limits: `ContentLoadInTests` 6/6, `PlaceSkeletonTests` 11/11, `PlaceChangeLayoutTests` 1/1, no hang. Full suite **990/990**.
- **Hang:** no stuck processes were found.
- **Flags:**
  - No test covers the new view behaviour.
  - A stale "5.10a.4" comment in `AhaFlight.swift`.
  - The DECISIONS.md entry sits at the bottom of the file.
  - No way into search after a failed My location.
- **Next:** Tessa's device check.
- Findings: `.agent-reports/5.10a.5/findings.md`.

---

# Build 5.10a.4: slower, ordered place-change landing

Updated October 9, 2026.

- **Done:** built and tested the uncommitted 5.10a.4 changes: city line (0.8 s, 8 pt rise), then the card (+0.25 s, 0.7 s), then the compass (+0.6 s, 0.7 s). Launch is unchanged.
- **Build:** compiled first time; no code or test fixes needed.
- **Tests:** `ContentLoadInTests` got a time limit and a test pinning the new `replay*` constants. The three suites pass 18/18; full suite **990/990**.
- **Stall:** the earlier stop was the interrupted test call; no stuck processes were found.
- **Flags:**
  - The 0.8 s reveal may run at 0.15 s.
  - `placeRevealFade` has a stale comment and an unnamed + 0.1.
  - The DECISIONS.md entry sits at the bottom of the file.
  - No way into search after a failed My location (from 5.10a.3).
- **Next:** Tessa's device check.
- Findings: `.agent-reports/5.10a.4/findings.md`.

---

# Build 5.10a.3: hidden city line + shimmer skeleton

Updated October 9, 2026.

- **Done:** built and tested the uncommitted 5.10a.3 changes.
  - The city line is hidden during My location and fades in at 0.5 s.
  - The skeleton has shimmering blocks and no "Finding" text, and fades into the card at 0.5 s.
- Compiled first time. One test error fixed (test only): `pendingPlace()` omitted the zone a pending place always has. Full suite **989/989 pass**.
- **Flags for Tessa:**
  - After a failure the hidden city line leaves no way into search.
  - The 0.5 s reveal may run at the 0.15 s token fade.
  - The DECISIONS.md entry sits at the bottom of the file.
  - "5.10a.3" was the compass entrance's number.
- **Next:** Tessa's device check and answers to the flags; then the compass entrance, under a new number.
- Findings: `.agent-reports/5.10a.3/findings.md`.

---

# Build 5.10a.2b: sentence stays, slot held, skeleton minimum

Updated October 9, 2026.

- **Done:**
  - The sentence never leaves on a place change and keeps the selected date. Only the city token cross-fades: "your location", then the city.
  - The load-in replays for the card and compass only.
  - The card slot is held from the first frame.
  - The skeleton stays at least 350 ms once shown, then cross-fades into the card.
- **Tests:** 5 new in `PlaceSkeletonTests`, plus `PlaceChangeLayoutTests`, which samples every 16 ms through a 700 ms fix. Full suite **988/988 pass**.
- **Hang:** no stuck processes were found. The new suite didn't hang under time limits; its pixel check was broken (16-bit capture) and is fixed.
- **Not done:** no simulator recording or extracted frames this run; the 16 ms sampling test is the frame evidence.
- **Next:** Tessa's device check, then 5.10a.3 (compass entrance).
- Findings: `.agent-reports/5.10a/5.10a.2b-findings.md`.

---

# Build 5.10a.2: card skeleton during Use my location

Updated October 9, 2026. Continued from Codex's uncommitted work.

- **Done:** when the fix takes over 400 ms, a skeleton sized by the replaced card holds the slot. Moon outline breathing, quiet bars, "Finding your location…" on the date line. 200 ms cross-fade into the real card. No compass or bottom bar until the card is in. VoiceOver focus moves to the card.
- A failed fix, a refused prompt or Location Off shows "Couldn't find your location. Try again, or search for a city." inside the skeleton. A retry shows "Finding" at once.
- 6 new `PlaceSkeletonTests`; full suite **982/982 pass**.
- **Not done:** no on-screen check this run (a slow fix is hard to stage in the simulator); needs a device look.
- **Next:** 5.10a.3 compass entrance + readout fade + Now pulse (LOADER.md §12.4, §12.4.1).
- Findings: `.agent-reports/5.10a/5.10a.2-findings.md`.

---

# Build 5.10c: stronger day-arrow response

Updated October 9, 2026.

- ‹ › only: pressed scale **0.88**, `surfaceRaised` + **10% white**, visible for at least **90 ms**, then a **0.15 s spring** release.
- One **soft 0.5** impact per enabled arrow step; none for disabled arrows, Today, or calendar selection. Shared button feedback is unchanged.
- The extended regression drives press + quick release and samples both arrow frames every 16 ms for ~0.5 s across all four §9.19 dates, both directions, plus spread dates.
- Simulator held/quick presses each stepped exactly once, with invariant 44 pt arrow frames and card layout. Full suite: **974/974 pass**.
- Findings and screenshots: `.agent-reports/5.10c/`.

---

# Build 5.10b: day-arrow transient fixed

Updated October 9, 2026.

- Reproduced the four date-dependent cases before changing code and traced the movement to `MadlibSentence`: its documented fixed line slot used `minHeight`, so fractional font metrics could make the sentence's layout height date-dependent during the tap transaction.
- Changed the slot to an exact height; card animation and the 5.10 press-feedback scoping remain enabled.
- Added a regression that samples both arrow frames every 16 ms for ~0.5 seconds, entering all four reported dates from both directions plus three spread dates.
- Post-fix device inspection: identical arrow/card coordinates on Oct 18 → 19, Oct 26, Oct 28, and Nov 10 → 11. Full suite: **973/973 pass**.
- Findings and screenshots: `.agent-reports/5.10b/`.

---

# Build 5.10: day arrows + landing-haptic audit

Updated October 8, 2026.

- `569e3b3`: fixed the floating tapped day arrow by scoping `PressFeedback`'s spring to scale and opacity; the spring can no longer animate a concurrent date-header relayout.
- Added the COMPASS-1.1.md §9.16 regression: 61 sequential real card renders at iPhone 17 and SE 3 widths; 2/2 focused cases pass, including Oct 3 and Oct 25 → 26.
- Landing haptic: no clear bug and no code change. It is intentionally soft and recovery-flight-only (LOADER.md §11.2.7), distinct from COMPASS.md §4.5's firm compass-lock tap. Full suite: **972/972 pass**.
- Findings and screenshots: `.agent-reports/5.10/`.
- `5122505` was pushed first, before either 5.10 item.

---

# Codex takeover: TestFlight 1.0 (8)

Updated October 6, 2026.

- 5.9.3a is complete at `1b66c3e` (the earlier report below had not caught up).
- Last recorded upload: 1.0 (7), same content as build 6, October 3.
- App build number changed from 7 to 8 in Debug and Release; marketing version stays 1.0 as confirmed by Tessa.
- Current verification: 648 tests / 970 cases in 49 suites pass; signed Release archive succeeds and its bundle is verified as 1.0 (8).
- Release assessment and paste-ready tester notes: `docs/TESTFLIGHT-BUILD-8.md`.
- Archive: `/Users/tc/app-ideas/moonbeam/build/releases/Moonbeam-1.0-build-8.xcarchive`.
- Upload succeeded October 6 at 9:13 PM PDT; Apple reports the uploaded package is processing.
- Tester notes have not been saved in Apple’s web interface because the browser session is signed out.
- Next: paste the tester notes after processing; physical-device permission recovery, transition and haptic checks.
- Known deferred work: loader accessibility review, main-screen AX reflow (5.5), parked day-arrow movement issue.
- No commits created during this takeover yet.

---

# Agent report: Step 5 (Design 1.1, Madlib)

_Updated 2026-10-06. Newest commit first. All commits are **local** (not pushed)._
_The previous report (Step 4 compass, through TestFlight prep) is now `step-4-compass.md`._
_Spec: DESIGN-1.1.md §2, §3.1a, §3.2, §3.3, §3.3a, §5, §7, §11; COMPASS-1.1.md; LOADER.md · decisions: DECISIONS.md 2026-09-30 "Design 1.1", 2026-10-01, 2026-10-02, 2026-10-03, 2026-10-05._

---

## `87d26be` · Build 5.9.3b.6: 150 ms load-in stagger; haptic when the moon lands (LOADER.md §11.2.7) · **local**

| Item | Change |
|---|---|
| Stagger | One constant, `ContentLoadIn.stagger` = **150 ms** (was 70), everywhere: sentence 0 → card 0.15 → compass 0.30 s. After Aha: **0.30 / 0.45 / 0.60 s** from the flight start (compass was 1.0 s) |
| Haptic | Soft tap (`.impact(flexibility: .soft, intensity: 0.6)`) once as the flying moon lands in the card; never without a flight. Reduce Motion: at the end of the loader's 0.2 s cross-fade |
| Docs | Your §11.2.7 + DECISIONS, plus an as-built note |
| Tests | **969 cases, all pass** (Xcode's runner, iPhone 17; Xcode back on the T2 iPhone) |

**Recordings:** `5.9.3/settings-recovery-b6.mov` (+ `10-…-8fps.png`) and `fast-launch-b6.mov` (+ `11-…-10fps.png`, a real cold
relaunch with location allowed). Both show sentence → card → compass, 150 ms apart.

**Not checked:** the haptic itself, which the simulator can't play. Please feel it on the phone: denied → Settings → allow → back.

**Device:** Debug build of `87d26be` installed on the **T2 iPhone** and launched (devicectl).

**Next:** your device check, then **5.9.3a** (line height / text width).

---

## `3935a87` · Build 5.9.3b.5: Aha out earlier; main screen by block around the flight (LOADER.md §11.2.6) · **local**

| Item | Change |
|---|---|
| Aha | Leaves **as the flight starts**: 0.25 s fade, up 6 pt. Gone before anything on the main screen appears |
| Main screen (after a recovery) | By block from the flight start, §2.1's fade + 8 pt rise: **sentence 0.30 s, card 0.45 s** (in before the 0.85 s landing), **compass 1.0 s** (after it). Was one 0.6 s fade over everything |
| Unchanged | §2.1 fast-launch load-in; Reduce Motion |
| Docs | Your §11.2.6 + DECISIONS, plus an as-built note |
| Tests | **968 cases, all pass** (Xcode's runner, iPhone 17; Xcode back on the T2 iPhone) |

**Recording:** `5.9.3/settings-recovery-b5.mov` (+ `9-settings-recovery-b5-6fps.png`): a real Settings recovery. Aha
out as the moon starts to shrink, then sentence, card, compass in that order.

**Device:** Debug build of `3935a87` installed on the **T2 iPhone** and launched (devicectl).

**Next:** your device check, then **5.9.3a** (line height / text width).

---

## `c4adb31` · Build 5.9.3b.4: the flight overlaps the landing (LOADER.md §11.2.5) · **local**

| Item | Change |
|---|---|
| Overlap | Flight starts **0.25 s before the ride ends** (ride's midpoint if it's under 0.5 s); the phase settles during the flight |
| Curve | Flight `cubic-bezier(.3, .3, .25, 1)`: moves from the first frame (was `.65, 0, .25, 1`, from rest); still 0.85 s |
| Aha | Rules unchanged; now readable ~1.15 s before its fade (the flight starts 0.25 s earlier) |
| Docs | Your §11.2.5 + DECISIONS, plus an as-built note |
| Tests | **967 cases, all pass** (Xcode's runner, iPhone 17; Xcode back on the T2 iPhone). New: the moon is never at rest across the handover |

**Recording:** `5.9.3/settings-recovery-b4.mov` (+ `8-settings-recovery-b4-6fps.png`): a real Settings recovery. The
landing crescent is already shrinking and moving in the first frame after it settles (in b.3 it sat unchanged for 2 frames).

**Device:** Debug build of `c4adb31` installed on the **T2 iPhone** and launched (devicectl).

**Next:** your device check, then **5.9.3a** (line height / text width).

---

## `149ebfc` · Build 5.9.3b.3: no pause after the moon lands (LOADER.md §11.2.4) · **local**

| Item | Change |
|---|---|
| Rest | **Gone.** The flight starts at the soft landing. The flight's curve already starts from rest, so landing → flight is one motion (no curve change) |
| Aha | Stays into the flight; fades **from 0.4 s in, over 0.3 s** (was 0.22 s at the start), as the city screen comes in. Readable ~1.4 s |
| Timing | Fix → flight 1.6–4.2 s (0.6 s shorter) |
| Docs | Your §11.2.4 + DECISIONS, plus an as-built note |
| Tests | **961 cases, all pass** (Xcode's runner, iPhone 17; Xcode is back on the T2 iPhone) |

**Recording:** `5.9.3/settings-recovery-b3.mov` (+ `7-settings-recovery-b3-6fps.png`): a real Settings recovery in the simulator.

**Check on the phone:** both eases meet at zero speed, so the moon barely moves for ~0.3 s around the landing. It never
stops, but if it still reads as a pause, the next step is a quicker flight start (`cubic-bezier(.4, 0, .25, 1)`) or
starting the flight ~0.15 s before the landing.

**Device:** Debug build of `149ebfc` installed on the **T2 iPhone** and launched (devicectl).

**Next:** your device check, then **5.9.3a** (line height / text width).

---

## `59de60b` · Build 5.9.3b.2: recovery, moon first (LOADER.md §11.2.3) · **local**

| Item | Change |
|---|---|
| Order | Fix lands → the moon **rides on at once, at the cycle's own speed**, easing out to a soft stop on the real phase. Label leaves as built. **"Aha" floats up 1.0 s before the landing**; **0.6 s rest**; then the flight |
| Ease | Cubic from the cycle's speed to rest: no dip at the handover, never backwards. The handoff's slow start is gone |
| Judgement call | A fast cycle just short of the target would overshoot a 1.6 s ride, so the ride is **shortened** instead (speed carries on). Open for you |
| Timing | Aha + city on screen 1.6 s; fix → flight 2.2 s (short ride) to 4.8 s (longest first ride) |
| Docs | Your §11.2.3 + DECISIONS, plus as-built notes |
| Tests | **959 cases, all pass** (Xcode's runner; +11) |

**Recording:** `5.9.3/settings-recovery.mov` (+ `6-settings-recovery-4fps.png`): a real Settings recovery in the
simulator (denied → Settings → granted → back). The moon carries straight into the ride (first install, so a lap),
"There we are." near the end, soft stop, flight onto "Waning Crescent · 13% lit". Findings: `5.9.3/findings.md`.

**Device:** Debug build of `59de60b` installed on the **T2 iPhone** and launched (devicectl; the product has the new ride code).

**Next:** your device check of 5.9.3c / b / b.2 on the T2 iPhone, then **5.9.3a** (line height / text width).

---

## `e7b4584` · `f18a68f` · Build 5.9.3b: transitions + phase ride, onboarding earthshine · **local**

| Commit | Change |
|---|---|
| `e7b4584` **5.9.3b** | Label leaves **at the fix** (measured 2.7–3.0 ms; target < 50 ms), its 0.7 s counted from the session start; Aha exit 0.35 s drifting up 6 pt, Aha in at 0.15 s over it. The moon keeps running, then **rides forward to the card's real phase** (`PhaseRide`, 1.6–4.2 s, handoff ease), rests 0.4 s, flies with no phase change. **First ride after install: +1 lap** (`hasSeenFirstFindPass`; Show onboarding / `-resetOnboarding` clear it). Reduce Motion: 2 s hold, cross-fade to the real phase. Your doc changes included |
| `f18a68f` **Onboarding earthshine** | §11.6 item 5: onboarding moon's dark side is earthshine, matching the loader |
| Tests | **948 cases, all pass** (Xcode's runner; +20: ride, round-trip, flag, session minimum, Reduce Motion) |

**Label stall cause** (details in `5.9.3/findings.md`): it waited for the moon's run to full (up to 2.05 s), its 0.7 s
counted from its own return (+0.2 s), and its exit snapped 8 pt down as it began.

**Frames:** `5.9.3/aha-ride.mov`, `3-aha-ride-4fps.png` (first ride with its lap, landing on "Last Quarter · 53%"),
`4-label-aha-overlap.png`, `5-onboarding-earthshine.png`.

**For your check:** (1) the ride's ease starts slow after a running moon, so look for a hitch; (2) first Aha is now
~4.8 s; (3) the extra lap only happens on a *recovery*, because onboarding → Allow has no Aha; (4) the Aha flare isn't used
any more (glow follows k), the code is still there.

**Next:** your device check, then **5.9.3a** (line height / text width).

---

## `ab40fbe` · Build 5.9.3c: moon smoothness (LOADER.md §11.3) · **local**

Your prompt said 5.9.3a, but it pointed at §11.3 + `MoonLoader.swift`, which §11.4 calls **5.9.3c** (first in the
order), so I built that. Line height / text width (§11.1) aren't started.

| Item | Change |
|---|---|
| Month | Handoff timing: 2.2 s sweep, **0.4 s at full**, 2.2 s back; each sweep eased `q − 0.85·sin(2πq)/2π` |
| 4b | Already `PhaseGlyph`'s geometry: reused, so it lands on the card with no swap |
| Dark side | Earthshine `#2A2127`, blending to the card's disc during the flight |
| Glow | Halo 0.12 + 0.88k / scale 0.94 + 0.1k; tight glow 0.35k (no separate clock) |
| Stop | 2.6×, then slows steadily to rest over the last 0.4 s (was an instant freeze); +0.2 s per run-out |
| Docs | LOADER.md §11 + DECISIONS + STATUS from you, plus as-built notes; `design/1.5-loader-polish/` |
| Tests | **928 cases, all pass** (Xcode's runner; +5). The command-line `xcodebuild test` hung on "Pseudo Terminal Setup Error" after compiling and was stopped at 10 min |

Frames + findings: `5.9.3/` (cycle contact sheet, `loader-cycle.mov`, a held message moon). The eased stop isn't
recorded; tests cover it.

**Open for you:** `MoonStyle` switch not added (only 4b is drawn); handoff 0.8 pt blur left out; onboarding's moon
disc still `bg` (should it be earthshine too?).

**Next:** your check, then **5.9.3b** (transitions + phase ride).

---

## `6966469` · `926d0ec` · `c98757e` · `4c6928c` · Build 5.9.2 flow pass: your A/B/C calls + Forget saved place · **local**

| Commit | Change |
|---|---|
| `6966469` **A** | A reason known before the cycle starts (permission off etc., no saved place): the moon stays at the hold phase, no 2.6× spin. Message in at ~1.55 s (was ~3.3 s) |
| `926d0ec` **B** | Loader stays at least **1.1 s** (was 700 ms), so the entrance finishes (label in at 1.02 s) |
| `c98757e` **C** | Aha's run to full starts **as soon as the fix lands**; Aha at full. The 1.8 s search minimum is gone; the label keeps 0.7 s (its fade-in) so a fast fix doesn't flash it. Fix while waxing: Aha ~0.7 s after the label; past full: ≤ 1.85 s after the fix. Supersedes `1c3b8ac`'s "Aha up to 1.85 s later" |
| `4c6928c` **Forget saved place** | Beside Show onboarding, same builds (DEBUG / TestFlight), **removed with it before 1.0**. Clears last-viewed + recents, then reruns the launch flow. Permission and onboarding untouched |
| Tests | **622 tests / 923 cases, all pass** (Xcode's runner, iPhone 17 simulator). +5: known reason holds, fast-fix Aha, Aha past full, forget → message, forget → found again |
| Device | Debug build installed on the **T2 iPhone** and launched (devicectl; the product has `forgetSavedPlace`) |

**Try on the phone:** Settings → Moon Signal → Location → Never, then Forget saved place → the moon holds, "can't see
your location" at ~1.5 s → Open Settings → While Using → back: searching, then Aha as the moon reaches full, and the
flight into the card. With location allowed, Forget saved place is just an ordinary launch (it finds you again).

**Not checked:** the button pair on screen (no screenshot; it's two text links in an `HStack`, stacked if they don't
fit); no new simulator recording of A / C. The destination in Xcode is the iPhone 17 simulator again (it was set to
the T2 iPhone, where the test target can't sign).

**Next:** your device check. Then re-record recovery → Aha, and walk the remaining flows on screen.

---

## `1581c4e` · `1c3b8ac` · Build 5.9.2 default-size flow pass, part 1 · **local**

Findings: `5.9.2/main-flows/findings.md` (shots in `main-flows/iphone17/` are from the previous run, which stopped
before writing them up).

| Item | Change |
|---|---|
| `1581c4e` | Committed the previous session's docs: 6/6 accessibility deferred, default-size flow pass next (Tessa) |
| `1c3b8ac` **Aha fix** | Aha's text came in over a dark moon: after 1.8 s of searching the moon is past full, and the run to full went through new (1.49 s). Run-out now under the label; flare + Aha only at full. Up to 1.85 s later |
| Tests | **618 tests / 919 cases, all pass** (Xcode's runner); new `ahaWaitsForFull`, `ahaStep` updated |

**For you:** (A) known-reason messages take ~3.3 s, with a fast 2.6× month just before the stop. I'd skip the cycle
when the reason is known before 840 ms (message at ~1.55 s). (B) The ≥ 700 ms loader hold predates the entrance, so
a fix just past 400 ms shows a half-faded still moon; raise it to ~1.1 s? (C) OK with Aha being up to 1.85 s later,
or shorten the 1.8 s search instead?

**Next:** re-record recovery → Aha; walk permission / Settings / search-from-message on screen.

---

## `44e1eb4` + `f580df9` · Build 5.9.2 (5/6): small screens and large text · **local**

| Item | Change |
|---|---|
| Fit decision | Measures the current message's natural height at the current Dynamic Type size; the default layout is unchanged when it fits |
| Compact | 140 → 96 pt moon, lifted 28 pt; headline/body base sizes step together to 0.8× while continuing to scale with Dynamic Type |
| AX fallback | Only the message region scrolls if the compact form still does not fit; actions remain reachable |
| Button | Visual matrix found the primary grew at AX sizes; fixed by keeping this loader CTA at its default content size. It is exactly 56 pt high in all 30 cells; the full title remains available to VoiceOver |
| Validation | **30 / 30 visual cells pass** and **918 / 918 tests pass**; clean Xcode build. Five messages × iPhone 17 / SE 3 × default / AX1 / AX5. All copy is readable, actions have hit points, and every overflow case scrolls. Full findings + 8 lean screenshots: `5.9.2/5-ax/` |

The primary is `346 × 56` on iPhone 17 and `319 × 56` on SE 3 at every tested size. iPhone 17 default / AX1 fit;
all AX5 states scroll. SE 3 AX1 and AX5 overflow states scroll; AX5 First ask takes two swipes. Secondary text
actions still scale and wrap. No truncation or overlap found.

**6/6 note:** the invisible outgoing “Finding your location…” label remains in the accessibility hierarchy behind
a settled message; address with the VoiceOver focus/exposure work.

**Next:** §10.6 Reduce Motion / VoiceOver (6/6), including focus moving to the message headline.

---

## `1cdae86` · Build 5.9.2 (4/6 follow-up): hold phase is a waxing gibbous · **local**

| Item | Change |
|---|---|
| **Hold phase** | `PhaseCycle.holdElapsed` now solved in the waxing half: ~83% lit, lit right, dark sliver on the **left** (was the handoff's waning one). The loader appears on it, the month grows toward full from it, messages freeze on it |
| **Onboarding moon** | `OnboardingMoon.geometry` matches (waxing, 83%); the test that keeps the two in step still holds |
| **Aha** | Run to full from the hold is now ~0.2 s (a new test checks it is under a quarter of the run-out month) |
| Docs | LOADER.md §10.2 (hold phase), DECISIONS 2026-10-06 |
| Tests | **617 / 918, all pass** (Xcode's runner); hold-phase, entrance and run-out tests rewritten for the waxing side |
| Shot | `5.9.2/aha/4-hold-waxing.png`: App permission off, moon frozen at the new hold phase |

**Not re-shot:** the Aha / fly frames are from before this change (they show the old waning run-up before full; the
Aha frame itself is at full either way).

**Next:** §10.5 small screens / large text (5/6), §10.6 Reduce Motion / VoiceOver (6/6). Stopped here as asked.

---

## `4c6aea9` · Build 5.9.2 (4 of 6): "Aha" after a recovery, restricted copy · **local**

Spec LOADER.md §10.4 (as-built note added). Shots `5.9.2/aha/` (iPhone 17, default size): `1-aha.png`,
`2-fly-early.png`, `3-fly-late.png`, plus the source recording `recoveryAha.mov` (DEBUG `-screenState recoveryAha`:
No fix, then a fix and Try again on their own).

| Item | Change |
|---|---|
| **Aha** | Only after Try again, Allow at First ask's prompt, back from Settings allowed, or the search row from a message. Label ≥ 1.8 s, then the moon runs to full at 2.6×, glow flares, line + city fade in and rise 10 pt, hold 2 s |
| **Lines** | "Aha, there you are!", "Hey, found you.", "There we are."; never the same twice in a row **within a session** |
| **Fly** | The loader stays over the screen; the moon flies 0.85 s into the card glyph's real frame (anchor preference), full → today's phase, glow → 0.35; Aha out 0.22 s, 3 pt up; screen fades in 0.6 s after 0.25 s (no stagger, no rise); the card's glyph shows as the moon lands |
| **VoiceOver** | One element, "Hey, found you. Irvine, CA", announced when it appears |
| **Restricted** | Body "Location access is limited on this iPhone. You can still search for a city."; button aligned with the other messages' (the link's room is kept, hidden) |
| **Clock** | The loader has its own clock (`loaderNow`, real time). Found while recording: DEBUG states pin `now` to Oct 2, so the flight read as finished and the moon jumped into the card. Fixing it also gives DEBUG shots the real 840 ms entrance hold |
| Tests | **617 tests / 918 cases, all pass** (Xcode's runner). +7: Aha after recovery / after the prompt / not on an ordinary launch, line rotation, VoiceOver label, flight endpoints, the loader's Aha step |

**Seen in the recording:** the recovering moon runs from the (waning) hold phase through a long dark new moon
before full, and Aha's text can be in before the moon is full. The hold-phase mirror (next) is meant to fix that.

**For you:** (1) Persist the last line across launches? That needs a small stored value; I didn't add it without
asking. (2) Onboarding's own location prompt doesn't get Aha (I read "the iOS prompt" as First ask's); say if it should.

**Next:** the hold phase mirrored to a waxing gibbous + onboarding moon (this run), then §10.5 small screens / large
text, §10.6 Reduce Motion / VoiceOver.

---

## `7861a24` · `fd777ad` · `c50d987` · `37361ab` · Build 5.9.2 (1–3 of 6): location flow, messages · **local**

Spec LOADER.md §10 (Tessa's handoff `design/1.4-location-flow/`). Progress log: `progress.log`. Report:
`5.9.2/5.9.2-messages.md`; shots `5.9.2/shots/` (the five messages + one mid-transition, iPhone 17, default size).

| Commit | Item |
|---|---|
| `7861a24` | (1/6) **Launch screen** is `bg` (#1B1519), not black |
| `fd777ad` | (2/6) **Hold phase + entrance** (§10.2): moon starts at the onboarding phase, fade + 8 pt rise, label at 320 ms, cycle at 840 ms; runs out at 2.6× to a target, never mid-cycle; glow breathe / pulse / flare |
| `c50d987` | (3/6) **Messages** (§10.1–10.3): no saved place and no fix → the loader stops on First ask / App permission off / Services off / Restricted (search is the button, no Settings) / No fix (timeout or offline). Searching ≥ 1.2 s, moon freezes at the hold phase, glow pulses, message fades in and rises 16 pt. Use my location, Don't Allow, Open Settings and back, Try again, Search for a city all handled; return = message gone at once, cycle back after 0.2 s. A saved place still opens directly. The no-place "Use my location" button is gone |
| `37361ab` | (3/6 follow-up) DEBUG `-screenState messageFirstAsk / messageDenied / messageServicesOff / messageRestricted / messageNoFix` for the shots; the 2 `PhaseCycleTests` warnings fixed (hold-phase test now `@MainActor`) |
| Tests | **610 tests / 911 cases, all pass** (Xcode's runner, re-run after `37361ab`). New `LoaderFlowTests` (+3 for the search sheet's Use my location row from a message, which used to leave the loader stuck on it) |

**The 2-hour test hang:** two launch tests (`onboardingResetsToWaiting`, `timeoutFallsBack(false)`) launched with no
saved place. Since 3/6 that stops on a message, whose 1.2 s wait sat on a manual sleeper the test never fired. Both
now use a saved place (the no-place case is `LoaderFlowTests`). The four suites that wait on gates have
`.timeLimit(.minutes(1))`; that's what caught them. CLAUDE.md rules 6–7 committed with 3/6.

**Next:** 4/6 onward: "Aha" after a recovery (§10.4), small screens / large text (§10.5), Reduce Motion / VoiceOver
(§10.6: focus to the headline isn't wired yet).

**For you (from the shots):** (1) Restricted uses the app-permission body ("Allow location access…"), as the
handoff says, but a restricted user can't allow it: keep, or a restricted line? (2) With no link under it, Restricted's
button sits lower than the others'. Fine?

**Blocked / not done:**
1. **`xcodebuild test` can't run from this session:** it can't open a pseudo-terminal (`openpty: Operation not
   permitted`, sandboxed or not). Tests run through Xcode's runner instead.
2. **Warnings left:** 11 in `Vendor/Astronomy/astronomy.c` (comma operator; untouched, `Vendor/` needs your OK), and
   2 deprecations that showed up in this build, outside 5.9.2: `MoonTableFormatter.swift:145` (`attributed`, iOS 18)
   and `BuildChannel.swift:41` (`appStoreReceiptURL`, iOS 18). Xcode's issue list still shows a stale
   `timeoutFallsBack(hasLastViewed:)` time-out from the 09:26 run; that test has no arguments now and passes.
3. Shots are iPhone 17 at default size only; SE 3 / AX sizes come with §10.5.

---

## `1862e32` · `cf6e3ee` · `3e8f1f3` · Build 5.9.1: launch stall, content load-in, crescent start · **local**

Per DECISIONS.md 2026-10-05 "Launch: content loads in" (LOADER.md §2.1, §9). Report: `5.9.1/5.9.1-launch-fix.md`;
recordings `5.9.1/recordings/` (fast + slow launch, iPhone 17 simulator), frame sheets `5.9.1/shots/`, device
timings `5.9.1/traces/`.

| Commit | Item |
|---|---|
| `1862e32` | **Stall:** not reproduced on the T2 iPhone (~10 cold launches incl. your home-screen taps, all `ready` in 0.25–0.45 s; with a fix held 3 s the moon showed at 579 ms). Fixed at the likely cause: `locationServicesEnabled()`, which Xcode flagged on this device as able to block the main thread, ran before the first frame and before the 400 ms wait; now read only for not determined / denied. **4.8 retry** could cancel the launch fetch (reproduced in a test: launch opened with no place); now skipped until `ready`. os_signposts kept |
| `cf6e3ee` | **Load-in:** no whole-screen fade; sentence → card → compass, opacity + 8 pt rise, 300 ms, 70 ms apart; Reduce Motion: no rise. After the phase cycle, same, as the loader fades out (200 ms). Runs once per arrival. DEBUG `-screenState launchFast` / `launchSlow` |
| `3e8f1f3` | **Crescent:** the loader's month starts 25% lit (60°), solved from the eased curve; first quarter 0.23 s later, full at 1.43 s |
| Tests | **562 tests / 857 cases, all pass** (was 552 / 843) |

**For you:** (1) Look at the final build on the phone: it's installed on the T2 iPhone; my question to you didn't go
through. (2) No Instruments trace: this session can't run `xctrace`; the signposts are there for your own trace.
(3) The system launch screen is **pure black**, and the `bg` backdrop then comes up over it. That could be the
"scrim" feel. Want a `bg` launch-screen colour? (Info.plist + colour asset.) (4) Is 25% the right start? It's on
the fast part of the ease.

---

## `5e2ba79` · Build 5.9: launch loader · **local**

Spec LOADER.md, all sections (as built §8), per DECISIONS.md 2026-10-03 "Launch loader simplified". Report:
`5.9/5.9-launch-loader.md`; 20 shots + 4 contact sheets in `5.9/shots/` (loader × iPhone 17 / SE 3 × default / AX1 / AX5,
a 0.15–5.2 s phase series, the fast fix, and the screen after the timeout).

| Item | Change |
|---|---|
| Under 400 ms | No loader; the screen fades in over 250 ms. Backdrop only until then |
| Over 400 ms | Centred 140 pt phase-cycle moon, forward, 4.8 s month, eased at new / full, glow brightest at full; "Finding your location…"; held ≥ 700 ms, then a cross-fade |
| While loading | Nothing else is built: no sentence / "a city", card, compass, pinned bar, DEBUG readout or Show onboarding |
| A11y | Reduce Motion: still full moon, glow only fades. VoiceOver: announced once per launch, then focus to the sentence. Text wraps at AX sizes, moon stays 140 pt |
| State | `LocationViewModel.launchStage` (`LaunchStage`), waits through an injected `sleep`; after onboarding it waits again |
| Docs in this commit | Your uncommitted DECISIONS (2026-10-03), LOADER.md rewrite, STATUS, DESIGN-REVIEW Dynamic Type note, `CURRENT_PROJECT_VERSION` 7 and `design/1.1/loader-1a-phase-cycle.mov`; plus LOADER.md §8, LOCATION.md §3 note, DECISIONS 2026-10-05, STATUS, DESIGN-REVIEW, CLAUDE.md count |
| Tests | **552 tests / 843 cases, all pass** (Xcode's runner); new `LaunchLoaderTests`, `PhaseCycleTests` (21 cases; the old total was 822, not 823) |

**For you:** (1) a launch timeout falls back **quietly**, with no failed-fetch note. LOADER.md §2 mentions a note but
defers to LOCATION.md §3, which has none. Confirm, or I add it. (2) The month starts at new, as the mock does, so a
fix at ~450 ms shows mostly glow; starting at a quarter would show more moon. (3) Text 17 pt `body` (mock 16).
Not checked: a real slow fix on device, and Reduce Motion / VoiceOver on screen.

---

## `305080b` · TestFlight prep: build 5 · **local**

> **Correction (Tessa, 2026-10-03):** uploaded twice, as **1.0 (6)** and **1.0 (7)**. `CURRENT_PROJECT_VERSION` is now 7 (next upload 8); STATUS.md item 10 updated. Committed as `c695c94`; Release build re-checked: CFBundleVersion 6.

1.0 (5): `CURRENT_PROJECT_VERSION` 4 → 5 (app target, Debug + Release). Everything since build 4 (`2be3270`): the
Compass 1.1 spike (5.4.1–5.4.8) and 5.6. Tester notes, Release checks and known issues: STATUS.md item 10.
Release build (generic iOS, unsigned) checked: version 5, fonts, OFL texts, privacy manifest, dark, name, iOS 26.0,
export compliance, location strings, icon renditions; DEBUG code compiled out (0 `DebugScreenState` / debug-readout
symbols). **536 tests / 823 cases, all pass.** Not archived or uploaded. Xcode's destination is back on "Any iOS Device
(arm64)". Your DESIGN-REVIEW.md note (Dynamic Type) is still uncommitted.

---

## `f0e9140` · Build 5.6 [spike]: pinned compass bar while the dial's centre is below the fold · **local**

Spec COMPASS-1.1.md §9.6, DESIGN-1.1.md §4.1 (as built §9.18). Report: `5.6/5.6-pinned-bar.md`; 54 screenshots +
contact sheets `5.6/shots/` (9 states × iPhone 17 / SE 3 × default / AX1 / AX5), scroll check `5.6/shots/5.6-scroll-*`,
centre / fold numbers `5.6/probe/summary.txt`.

| Item | Change |
|---|---|
| Rule | `showsPinnedBar`: compass shown and the dial's centre below the fold (home indicator, or a bottom note's top) |
| Sensors | Also run while the bar shows, so its heading is live with the compass off screen (COMPASS.md §1) |
| Bar | 64 pt glass capsule: live readout + **Compass ↓** (scrolls the compass to the top); amber with the lock text on lock; on top of a bottom note |
| AX | "↓" button when "Compass ↓" doesn't fit (first try truncated the lock text); text capped at AX1 |
| Fixed before commit | The fold counted the bottom inset twice, so the bar showed too early on the SE 3 with a note |
| Tests | **536 tests / 823 cases, all pass** (Xcode's runner); 6 new pinned-bar tests in `CompassViewModelTests` |

| Default size | Dial centre | Fold (no note / Precise) | Bar |
|---|---|---|---|
| iPhone 17 | 638.3 | 840 / 758.7 | never |
| SE 3 | 582.5 | 667 / 585.5 | never (3 pt clear) |

**For you:** at the default size the bar **never shows**, even on the SE 3, with the 5.4.7 / 5.4.8 card. It shows at
xxxLarge (SE 3 always; iPhone 17 with a note) and at every AX size. AX breakages for 5.5 are in the report: the "↓"
fallback, the bar repeating a visible readout, bar + note taking ~40% of the SE 3 at AX1, and the wrapped lock pill.
"Compass ↓" was checked by running its scroll from a temporary trigger, not a real tap.

---

## `86dc152` · Build 5.4.8 [spike]: "After midnight" 13 pt on one line, no-rise card no longer grows · **local**

Spec COMPASS-1.1.md §9.16 item 1 (as built §9.17). Report: `5.4.8/5.4.8-after-midnight.md`; 12 screenshots
`5.4.8/shots/` (no-rise day and Oct 2 × iPhone 17 / SE 3 × default / AX1 / AX5).

| Item | Change |
|---|---|
| "After midnight" / "Not today" | Own font, `Theme.Fonts.missingEvent` 13 pt Young Serif; out of the shared scale; held in a time's slot so "Sun 12:20 AM" stays on the directions' line |
| Card | No-rise day = normal day height (iPhone 17 181.3, SE 3 181.5); other columns at 100% |
| Docs in this commit | Your uncommitted §9.16, build order, DECISIONS entries, DESIGN-REVIEW ‹ › bug, `design/bugs/`; §9.17 as built, STATUS, CLAUDE.md count |
| Tests | **530 tests / 812 cases, all pass**; new `MoonCardHeightTests.noRiseDayKeepsHeight` (real engine, both widths) |

**For you: 13 pt, not 15–20 pt.** On the SE 3, beside Up now and Moonset, Moonrise has 100.5 pt of text width;
"After midnight" needs 113.4 pt at 15 pt (13.3 pt is the most that fits; 16.8 pt on the iPhone 17). I kept "one line,
others at 100%, same height" over the range. Pick: 13 everywhere (built), or 16 on 402 pt phones and 13 on the SE 3.
These card heights are ~46 pt more than 5.4.7's report gives (135.7 / 140); both days here were measured the same way,
so compare like with like.

---

## `4552635` · Build 5.4.7 [spike]: Up now between Moonrise and Moonset, card 46 pt shorter · **local**

Spec COMPASS-1.1.md §9.14 (as built §9.15), mocks `design/1.3-upnow/` 7a–7c. Report: `5.4.7/5.4.7-upnow.md`;
36 screenshots + contact sheets: `5.4.7/shots/` (6 states × iPhone 17 / SE 3 × default / AX1 / AX5); AX5 card
previews `5.4.7/previews/`.

| Item | Change |
|---|---|
| Moon up | ↑ Moonrise · Up now · ↓ Moonset; glyph on a connector (solid rise → now, dotted now → set); "Up now" 20 pt + live bearing; locked on the Moon → middle cell outlined |
| Moon down / other dates | Rise and set at the card's ends, one dim dotted line; pill row and "● Rises …" gone |
| Height | Same up and down at every size (hidden twin of the other state) |
| AX sizes | Three columns don't fit at AX1 / AX5 → rise / set halves + the 5.4.6a pill, VoiceOver order kept |
| Fixed | AX5 cut the Moonrise direction to "57° E…" (also without 5.4.7's changes; likely since 5.4.6c) |
| Docs in this commit | Your uncommitted §9.14 + DECISIONS entry, `design/1.3-upnow/`; §9.15 as built, DECISIONS as built, STATUS, CLAUDE.md count |
| Tests | **528 tests / 809 cases, all pass** (Xcode's runner); new `RiseSetLayoutTests`, `MoonCardHeightTests` (rendered up = down) |

| Default size, moon up | Card | Saved | Dial face bottom | Fit step |
|---|---|---|---|---|
| iPhone 17 | 181.7 → 135.7 | **46** | 814 → 768 (**106 above the fold**) | connector, 100% |
| SE 3 | 186.0 → 140.0 | **46** | 745 → 699 (32 past); centre 582.5, now above every bottom bar | no connector, 100% |

**For you:** 46 pt, not ~34 (the pill's 10 pt spacing goes too). On the no-rise day all three columns drop to 80% and
"After midnight" wraps (both phones; one line on the iPhone 17 in 5.4.6c). The SE 3's gaps (15.75 pt) are too small
for the connector. With the moon down, VoiceOver no longer says when it rises next. Lock outlines now hug their cell.
Watch item as specified: tonight's rise sits left of "Up now" in the morning (01, 02).

---

## `efb52c1` · Build 5.4.6c [spike]: notes in a bottom bar, 24 pt readout, 28 pt needle · **local**

Spec COMPASS-1.1.md §9.4, §9.12 (as built §9.13). Report: `5.4.6/5.4.6c-bar.md`; 84 screenshots + contact sheets:
`5.4.6/c/` (14 states × iPhone 17 / SE 3 × default / AX1 / AX5).

| Item | Change |
|---|---|
| Bottom bar | Precise off (Use Precise), low accuracy, Nearby, aha in one bar above the home indicator; dial dims in low accuracy |
| Bar fixes | Use Precise beside the text (was always under it, 127 → 82 pt); text capped at AX1; note held while sensors pause (no flicker) |
| §9.12 | Readout / pill 24 pt, 0.7× capitals, padding 10 / 18; missing-cell labels aligned, "After midnight" in the time font; needle 28 pt; phase line one line |
| Tests | 521 tests / 797 cases **all pass** (Xcode's runner); 3 stale 5.4.6b tests fixed; 2 new held-note tests |

| Default size | Dial centre | Face bottom | Bar tops (Precise / low / Nearby / aha) |
|---|---|---|---|
| iPhone 17 | 684 | 814 | 758 / 776 / 776 / 792 |
| SE 3 | 628.5 | 745 | 585 / 585 / 603 / 619 (covers the centre) |

**For you:** a bar covers the dial's bottom on load (centre on the SE 3); AX1 cap is my call; "After midnight" wraps
on the SE 3 at 0.8×.

---

## `ed294b1` · Build 5.4.6b [spike]: 260 pt dial, more space, short needle, "After midnight" · **local**

Spec COMPASS-1.1.md §9.1, §9.3, §9.7, §9.10 (as built §9.11). Fit report: `5.4.6/5.4.6b-fit.md`; 78 screenshots +
contact sheets: `5.4.6/b/` (13 states × iPhone 17 / SE 3 × default / AX1 / AX5, real app via DEBUG `-screenState`).

| Item | Change |
|---|---|
| Dial | Face **260 pt** on the iPhone 17 (was 196), 233 on the SE 3: sized by width so the side labels stay on screen. Ticks, distances, letters, crosshair scale |
| Needle / lock | 43 pt, 6 above the arc to the heavy ticks; Moon at 12 o'clock over it when locked; travelled arc solid only while locked |
| Labels | 10 pt from their mark at every angle |
| Gaps | Sentence → card **28** (was 20), card → readout **32** (24), readout → needle **~35** (~12); sentence 1.2× |
| Readout / pill | 20 pt, direction letters small like AM/PM |
| Card | Phase line to 0.85× before wrapping; label → time 2 pt; "After midnight" + "Sun 12:20 AM" / "Not today" (FR2 updated) |
| Docs in this commit | The uncommitted §9.10 / DECISIONS device-check notes; PRODUCT FR2, ASTRONOMY, DESIGN-1.1, DESIGN-REVIEW |

| Fit (default size) | Face bottom | Arc bottom | Labels (worst case) |
|---|---|---|---|
| iPhone 17 (874), moon up = moon down | 808 (66 above) | 824 (50 above) | 862 (12 above; 22 into the home-indicator band) |
| SE 3 (667), moon up = moon down | 739 (+72 past) | 755 (+88) | 793 (+126); dial **centre on screen** (44.5 above) |

**For you:** the ~300 pt dial doesn't fit across a 402 pt screen with labels outside the arc, so it's 260 (the mock's
size). A bottom label can sit in the home-indicator band (face 238 would clear it). On the SE 3 the dial's centre
is on screen at the default size, so §9.6's pinned bar wouldn't show there except in low accuracy and AX sizes.
On the SE 3, "Waning Crescent · 42% lit" still wraps at 0.85× (+25 pt card). The needle is 43 pt, not §9.10's ~28.
**Tests not run:** builds, but the test runner can't launch here; run `xcodebuild test` locally.

---

## `ed8700e` · Build 5.4.6a [spike]: compact card header, Up now pill · **local**

Spec COMPASS-1.1.md §9.2. Findings + screenshots: `5.4.6/5.4.6a-card.md`, `5.4.6/a1–a7-*.png` (Xcode previews).

| Item | Change |
|---|---|
| Header | One row: glyph · "Today · Fri, Oct 2" over "Last Quarter · 53% lit" · ‹ ›. VoiceOver keeps "at midnight" |
| Rise / set | Card padding 12 (was 16 / 18), row gap 10 (was 14), cells hug content (no 76 pt min); AM / PM still small |
| Up now | Pill "● Up now · 266° W" (36 pt, `#251C22`), `accent` outline when locked on the Moon; down: "● Rises 11:10 PM". Bar gone |
| Docs in this commit | The uncommitted 5.4.6 layout-pass docs (COMPASS-1.1 §9, DECISIONS, STATUS, DESIGN-REVIEW, LOCATION, LOADER.md), `design/1.2-layout/`, and `design/1.1/Moon Signal Loader.dc.html` |

**For you:** long phase names ("Waning Crescent · 21% lit") fall back to two lines at the default size (a5); the AX
header layout (text under glyph and ‹ ›) is my call; "Moonris / e" at AX5 is from before this build.
**Tests not run:** the build and test target compile, but the test runner can't launch here (pseudo-terminal error).
Run `xcodebuild test` locally.

---

## Fit on load · Compass 1.1 spike, default size

Report and screenshots: `5.4-fit/5.4-fit.md`. Real app, both simulators located in Irvine (Here), moon up.

| Phone | Good heading: face / arc / view bottom vs screen bottom | Low accuracy (simulator; note adds 46 pt) |
|---|---|---|
| iPhone 17, 402 × 874 | face **6 pt above**, arc +10 past, view +26 past (home indicator covers the face's lower 28 pt) | +40 / +56 / +72 past |
| iPhone SE 3, 375 × 667 (smallest supported) | +160 / +176 / +192 past: only the needle and the top of the arc show | +206 / +222 / +238 past: needle only |

**For you:** the dial doesn't fit on load on either phone; the 180 pt fallback wouldn't fix it either (iPhone 17
face would end 12 pt into the home indicator). That's the input for the pinned-bar rule (§6).

---

## `9a2a27c` · STATUS: Compass 1.1 spike built, fit on load, test count · **local**

STATUS.md items for the fix, 5.4.2–5.4.5 and the fit; CLAUDE.md test count (**504 tests / 750 cases / 38 suites**).

---

## `b8179f7` · Build 5.4.5 [spike]: sentence "Where can I find / the moon today / in …?" · **local**

| Item | Change |
|---|---|
| Copy | Lines "Where can I find" / "the moon" + date / "in" + place + "?"; date token **"today"** (was "tonight"), "on Sat, Oct 3" otherwise. VoiceOver "Where can I find the moon today in Irvine, CA?", "Date, today, button" |
| Fit rule | Unchanged. In the fit screenshots, Irvine, CA sits on three lines with no wrap or ellipsis on both phones |
| Tests | Formatter and view-model expectations updated |

---

## `878c922` · Build 5.4.4 [spike]: target labels outside the arc, Moon pulse · **local**

| Item | Change |
|---|---|
| Labels | "↑ Rise", "↓ Set", "Now", 12 pt fixed, 138 pt out with a `bg` halo; the ↑ / ↓ inside the rim are gone. Locked drops its label; within 15° "Now" wins (`CompassTargetLabels`) |
| Pulse | Ring 10 → 24 pt, 1.8 s, until the first lock this launch (`showsMoonPulse`, `hasLockedThisLaunch`); still ring under Reduce Motion |
| Tests | `CompassTargetLabelsTests` (lock, collision, across north), pulse tests in `CompassViewModelTests` |

**For you:** rise vs set collisions (polar only) aren't in the spec; moonrise keeps its label. "Now" at 3 / 9 o'clock
almost touches the Moon's disc (the HTML's 24 pt gap). Pulse and Reduce Motion not seen animating (previews are stills).

---

## `b67c3d9` · Build 5.4.3 [spike]: accuracy notes under the readout · **local**

Status line + Use Precise Location between the readout and the dial (10 pt under the readout), dial moves down
while they show; Nearby stays under the dial. No spacing values changed. Placement is checked in previews only.

---

## `a4c1230` · Build 5.4.2 [spike]: dial needle, ticks, numbers, serif cardinals, crosshair · **local**

| Item | Change |
|---|---|
| Needle | 3 pt round-capped, from the old capsule's 17 pt lead to 12 pt inside the rim; amber on lock |
| Ticks | 2° / 10° / 30° lines (7 / 11 / 15 pt), N tick amber, four paths |
| Numbers | Every 30° off the cardinals, Nunito 600 11 pt fixed, `dialNumber` `#A8939C` (5.1:1), hidden from VoiceOver |
| Cardinals | Young Serif, 58 pt out, E/S/W `textPrimary` |
| Crosshair | ±28 pt, 1 pt `faint`, 2 pt dot |
| Readout | Already 24 pt locked and unlocked |

**For you:** tick shimmer while turning is a device check (fallback 5° minors).

---

## `694ad2d` · Compass sensors start when any part of it is visible · **local**

`onScrollVisibilityChange(threshold: 0.1)` (was the default 0.5); `onDisappear` kept. DECISIONS.md 2026-10-02 and
COMPASS.md §1 ("on screen" = any part visible).

---

## `6044e4c` · Fix shared scheme's test target reference · **local**

Xcode's repair of the scheme's test-target ID (your call). `xcodebuild test` from my shell couldn't launch the
runner ("Pseudo Terminal Setup Error", no terminal), so it's unconfirmed from the CLI; Xcode's runner passes.

---

## `bb6e4d2` · Build 5.4.1 [spike]: lock highlight on the moon card · **local**

Findings and screenshots: `5.4.1/5.4.1-up-now.md`.

| Item | Change |
|---|---|
| Highlight | On lock, the matching cell (Moonrise, Moonset, Up now for the Moon) gets a 1 pt amber border, amber 10% fill and amber label. `MoonCardCell(lockedOn:)`, `LocationViewModel.highlightedCardCell` |
| Cells | Every cell is a padded box (8 / 10, radius 14) with a clear border, so nothing shifts on lock. **Moonrise/Moonset are boxes 6 pt apart; 5.2's hairline divider is gone** (as in the HTML) |
| Previews | Locked on moon / moonset / moonrise |
| Docs | DECISIONS.md as built, DESIGN-1.1.md §3.2 note, STATUS.md, CLAUDE.md test count |
| Tests | `MoonCardCellTests`. **495 tests / 736 cases across 37 suites, all pass** (iPhone 17 sim, via Xcode). No new warnings |

**For you:**
- **Divider:** say if you want the hairline back between the two boxes (finding 4).

---

## `1fa2bed` · Build 5.4.1 [spike]: Up now row on the moon card · **local**

Includes your pending Compass 1.1 docs: COMPASS-1.1.md, the design source, DECISIONS.md 2026-10-02,
DESIGN-1.1.md, DESIGN-REVIEW.md, STATUS.md.

| Item | Change |
|---|---|
| Row | "● Up now · 266° W" and a bar from the last rise to the next set, with the phase glyph as its thumb; down: "Below the horizon · Rises in 34 min / at … / tomorrow …", same height; hidden on other dates. AX sizes stack |
| Source | `CompassViewModel.upNow`, from the Moon target's position, pass and tick |
| Service | `MoonService.nextMoonrise(for:after:)` (Astronomy Engine forward search; fake scriptable) |
| Formatting | `UpNow`, `UpNowFormatter` (place's zone, VoiceOver sentences per §3) |
| Theme | `surfaceInset` `#251C22`, `faint` `#5E4D57`, `Fonts.caption` 11 pt |
| Tests | `UpNowFormatterTests`, `NextMoonriseTests` (§5 reference day), Up now in `CompassViewModelTests` (up, down, other dates, no compass, tick both ways, rise cached), contrast in `ThemeTests` |

**For you:**
- **Decide:** should the row show for any place, not just where the compass shows (finding 1)? Today it's hidden
  with location off, in Far, and before a searched city is matched to a detection. It also stops updating while
  the compass is off screen (finding 2).
- **The two rise times:** see screenshots 1, 5 and 6 for whether to drop the bar's end times (finding 3).
- **Not checked:** 375 pt phone, device.

---

## `2be3270` · TestFlight prep: build 4 · **local**

| Item | Change |
|---|---|
| Build number | `CURRENT_PROJECT_VERSION` 3 → 4 on the app target, Debug and Release. `MARKETING_VERSION` stays 1.0; test target untouched (1) |
| STATUS.md | Item 9: what's in build 4 since build 3 (5.8 moon arc, new icon, tap animation, onboarding Settings fix, TestFlight-only Show onboarding; sentence tokens have no pressed state yet; launch arguments not in it), the checks, and a tester checklist |

**Checked** (Release, generic iOS device, unsigned, clean derived data in `/tmp`):

| Check | Result |
|---|---|
| `CFBundleVersion` / `CFBundleShortVersionString` | **4** / 1.0 |
| Fonts | The four `.ttf` in the bundle and in `UIAppFonts`; both OFL texts |
| `PrivacyInfo.xcprivacy` | In the bundle: tracking false, no collected data, UserDefaults `CA92.1` |
| Also | Forced dark (`UIUserInterfaceStyle` Dark), display name "Moon Signal", minimum iOS 26.0, `ITSAppUsesNonExemptEncryption` false |
| App icon | `Assets.car` has AppIcon in **any**, **dark** and **tintable** (1024 × 1024 each); the 120 pt fallback PNG is the new art |
| Launch arguments | `strings`: 0 `-forceOnboarding`, 0 `-onboardingPage`, 0 `-resetOnboarding` (control `onboardingCompleted`: 1). `nm`: 0 launch-argument symbols; `forceShow` / `BuildChannel` present, as intended |
| Build | Succeeded. Warnings: `.attributed` (known), `appStoreReceiptURL` deprecated (new, item 2), `-Wcomma` in vendored `astronomy.c` |
| Tests | 473 tests / 706 cases across 34 suites, all pass (iPhone 17, via Xcode) |

**For you:**
- **Archive and upload are yours;** I didn't archive, sign or upload.
- **`strings` can't see the button text.** Swift stores strings of 15 bytes or fewer inline in the code, so
  "Show onboarding" shows 0 hits even though it's in. The same goes for `-onboardingPage`, so the symbol check
  is what proves the launch arguments are out (also true of build 3).

---

## `0d0f1c6` · Show onboarding button in TestFlight builds · **local**

Findings: `testflight-onboarding-button/testflight-onboarding-button.md`.

| Item | Change |
|---|---|
| `BuildChannel` | `isTestFlight` (receipt is `sandboxReceipt`), `showsOnboardingButton` (DEBUG or TestFlight). Testable forms |
| Forced flow | `debugShow` → `forceShow`, now in Release; the app passes the button's action only when `showsOnboardingButton`. Launch-argument parsing stays `#if DEBUG` |
| Tests | `BuildChannelTests` (sandbox / App Store / no receipt; button in Release and DEBUG) and a non-DEBUG forced-run-writes-nothing test |

**For you:**
- **One new warning:** `Bundle.appStoreReceiptURL` is deprecated (StoreKit's `AppTransaction` replaces it). I kept
  it as decided, since it's temporary.
- **Untested on a real TestFlight install:** check the button shows in build 4.

---

## `5dc68d5` · Onboarding: Use my location opens Settings when no prompt can show · **local**

Findings and screenshots: `onboarding-services-off/onboarding-services-off.md`. Includes your pending doc changes
(this decision, the TestFlight button decision, DESIGN-1.1.md §5).

| Item | Change |
|---|---|
| Logic | `useMyLocation()` reads the state first. Already Never or services off: no request; Settings opens (`settingsRequestCount` → the view opens the URL) and the upsell stays. Services off after the request: the same. Back authorized after that trip → main screen, completed. Real Don't Allow and restricted → "That's okay", unchanged |
| Tests | 7 new in `OnboardingViewModelTests` |
| Simulator | Never and services off: "That's okay" never appeared; still off → upsell; allowed → main screen. Location Services and permission restored afterwards |

**For you:**
- **Settings didn't open on Moon Signal's page in the simulator.** It showed its last page, or its home screen.
  It's the same URL "Enable location" already uses, so it's probably a simulator quirk. Check on device (it's
  in the build 4 tester checklist).

---

## `5f01158` · Tap animation on buttons · **local**

Findings and screenshots: `tap-animation/tap-animation.md`.

| Item | Change |
|---|---|
| Look | While pressed: scale 0.96, opacity 0.8, then `.spring(duration: 0.15)` back. Reduce Motion: opacity only |
| Where | One `PressFeedback` modifier, applied by `PrimaryButtonStyle`, `SecondaryButtonStyle`, `TextLinkButtonStyle` and the card's ‹ › style (the circle shrinks, not its 44 pt target). Replaces each style's own pressed opacity (0.75 / 0.6), so the dip is lighter |
| Checked | Preview of all three styles in each state; simulator taps fire exactly once (incl. a 1 s long press on ›), no layout jump |
| Tests | `PressFeedbackTests` (rest, pressed, Reduce Motion). **461 tests / 687 cases across 33 suites, all pass** |
| Docs | DECISIONS.md as-built; DESIGN-REVIEW.md item ticked; STATUS.md; CLAUDE.md counts |

**For you:**
- **Sentence tokens not done:** they're inline links in one `Text`, with no per-token pressed state. Leave
  them, dim the whole sentence on press, or rebuild them as buttons (a layout rework)? Open in DECISIONS.md.
- Values are "proposed, tune on device": the feel needs a phone.

---

## `5213b6b` · DEBUG onboarding trigger · **local**

Findings and screenshots: `debug-onboarding/debug-onboarding.md`. Includes your pending DECISIONS.md entry.

| Item | Change |
|---|---|
| Launch arguments | `-forceOnboarding` (shows it whatever the place, permission, flag); `-onboardingPage landing\|upsell\|declined` (unknown → landing; alone, picks the page of a natural first run without forcing it) |
| Button | DEBUG-only Show onboarding at the bottom of the main screen, text-link style (44 pt) |
| No stored state | A forced run skips the completed-flag write on every exit. Simulator: preferences untouched since 11:58 (flag still true, saved place still Los Angeles) |
| (new) | A forced "That's okay" while location is allowed stays up, instead of closing itself on the Settings-return rule. A real Settings return still works |
| Release | `strings` on an unsigned Release build: 0 hits for `-forceOnboarding`, `-onboardingPage`, "Show onboarding", the DEBUG method names; control `onboardingCompleted` present; the Debug binary has all three |
| Tests | `OnboardingDebugTriggerTests` (DEBUG-only, 10 tests / 14 cases): each argument, every forced exit writes nothing, the button, the declined hold, the Settings return |

**For you:**
- **Temporary:** remove before the 1.0 App Store build (DECISIONS.md, STATUS.md).
- Irvine vs Los Angeles in the screenshots is the location fix vs the saved place, not a state change.

**Both items:** Xcode went to iPhone 17 for tests and is back on **T2 iPhone**.

---

## `b3f0ed8` · App icon: Moon Signal variants · **local**

| Item | Change |
|---|---|
| Icon set | Placeholder (`any` / `dark` / `tinted-1024`) → `MoonSignal-AppIcon-Dark-1024` in the default and dark slots, `MoonSignal-AppIcon-Tinted-1024` for tinted. All 1024 × 1024, no alpha |
| Checked | Asset catalog compiles, no warnings. Tinted is grayscale on black, as iOS expects |
| STATUS.md | Item noted, with a device check (home screen in default, dark, tinted) |

**For you:** the default slot's `MoonSignal-AppIcon-Dark-1024 1.png` is a byte-identical copy of the dark file
(Xcode's " 1" naming). That's fine for a dark-only app; swap in a light design there if one comes. Not in
TestFlight build 3; it ships with the next build.

---

## `10bf1d4` · Step 5.8: Design 1.1 moon arc · **local**

Built ahead of the DEBUG onboarding trigger and the tap animation, which are still next (STATUS.md).
Findings and screenshots: `5.8-moon-arc/moon-arc.md`.

**What changed** (one commit, with your pending doc changes and `design/1.1/moon-arc-mockups.html`):

| Item | Change |
|---|---|
| Dial | 196 pt (was 220). Rim: ticks, letters, ↑/↓ only. Arc at radius 114: 1.5 pt `accent` 30% hairline for the travelled part, 3 pt dots 6.6 pt apart at 95% for the rest. Moon down / other day: all dots at 30%, end dots 30%, no glyph |
| Moon | 24 pt `PhaseGlyph` on a 4 pt `bg` disc, `moonLit` 16% glow, hairline edge; locked 28 pt with ring and glow |
| Indicator | 6 × 17 capsule at radius 130–147, beyond the arc. Dial view is 260 × 277 pt (5.4: 220 × 230) |
| Data | New `MoonPass` model + `MoonService.moonPass(for:containing:)` (engine + fake), sampled every 15 min, unwrapped. `CompassArc` / `CompassViewModel.arc`: the pass under way if the moon is up, else the pass from the day's moonrise; the 30 s tick moves the Moon along it |
| A11y | VoiceOver unchanged (the arc isn't exposed). Nothing on the arc animates; the lock is still animation-free with Reduce Motion |
| Tests | `MoonPassTests` (unwrapping, nearest sample, engine vs the §5 table, clockwise LA / anticlockwise Sydney, 15 min sampling, high latitude, fake) and 9 arc tests in `CompassViewModelTests`. **448 tests / 669 cases across 31 suites, all pass** (iPhone 17, via Xcode) |
| Docs | DECISIONS.md "5.8 moon arc: as built"; DESIGN-1.1.md §3.3a as-built + §7; ARCHITECTURE.md; STATUS.md; CLAUDE.md counts |

**For you:**
- **Open:** on passes that cross midnight, the day's rise/set dot can be a few degrees off the arc's end
  (the dots are the lock targets). Keep that, or snap the dots to the arc?
- **Today after moonset** shows today's finished pass dimmed (the spec's wording), not tomorrow's. OK?
- **Taller than planned:** ~47 pt, not 25–30. Check on your smallest phone; the spec's fallback is a 180 pt dial.
- **Halo vs arc:** looks fine to me (`4-locked-on-moonrise.png`); left as is.
- Xcode's run destination went to iPhone 17 for the tests and is back on **T2 iPhone**. In the iPhone 17
  simulator: Reduce Motion was turned on for screenshot 5 and back off; its location is now Irvine, CA.

---

## `64a99bc` · TestFlight prep: build 3 · **local**

**What changed** (one commit):

| Item | Change |
|---|---|
| Build number | `CURRENT_PROJECT_VERSION` 2 → 3 on the app target, Debug and Release. `MARKETING_VERSION` stays 1.0; test target untouched (still 1) |
| Included | Your `docs/DESIGN-REVIEW.md` "Motion and feedback" note; `xcshareddata/xcodecloud/manifest.json` (was untracked) |
| STATUS.md | Next item 8: what's in build 3 (everything since build 2 `55b64b3`: 5.1–5.4, 5.7, follow-ups, Step 2.2 fix 4; **not** 5.5/5.6) and a tester checklist |

**Checked** (Release, generic iOS device, unsigned, separate derived data so Xcode's isn't touched):

| Check | Result |
|---|---|
| `CFBundleVersion` / `CFBundleShortVersionString` | **3** / 1.0 |
| Fonts | `YoungSerif-Regular`, `NunitoSans-Regular` / `-SemiBold` / `-Bold` `.ttf` in the bundle and in `UIAppFonts`; both OFL texts |
| `PrivacyInfo.xcprivacy` | In the bundle: tracking false, no collected data, UserDefaults `CA92.1` |
| `-resetOnboarding` | **Not in the Release binary** (`strings`: 0 hits; control `onboardingCompleted`: present). The Debug binary has it |
| Also | `ITSAppUsesNonExemptEncryption` false, forced dark, display name "Moon Signal", minimum iOS 26.0, the 4.12 location text |
| Build | Succeeded. Warnings: the intentional `.attributed` one, plus `-Wcomma` in `Vendor/Astronomy/astronomy.c` (vendored, not touched) |
| Tests | 427 tests / 648 cases across 30 suites, all pass (iPhone 17 simulator, via Xcode) |

**For you:**
- **Archive and upload are yours;** I didn't archive, sign or upload.
- **Testers on build 2 won't see onboarding** after updating (they have a saved place or a location answer), by design.
  The STATUS.md checklist asks them to delete and reinstall to test it, and separately to check an upgrade.
- Xcode's run destination went to iPhone 17 for the tests and is back on **T2 iPhone**.

---

## `d6c2587` · Step 5.7: Design 1.1 onboarding · **local**

Built ahead of 5.5 / 5.6, which are deferred until after it (STATUS.md).

**What changed** (one commit, docs included):

| Item | Change |
|---|---|
| Flow | Landing → Location upsell → iOS prompt → "That’s okay" (only after Don't Allow). The prompt comes only from the upsell's **Use my location** tap, never at launch |
| Allow | Allow and Allow Once → main screen, normal launch flow (`start()`), detected city |
| Don't Allow | "That’s okay". **Got it** → main screen "a city" empty state. **Enable location** → app Settings; stays on "That’s okay", and back in the foreground authorized → main screen as for Allow (new rule) |
| Search instead | Main screen with the search sheet open, no prompt. Cancel leaves the empty state |
| When it shows | No saved place **and** permission not determined **and** onboarding not completed (new rule). Any exit sets the flag (`OnboardingStore`, `UserDefaults` key `onboardingCompleted`) |
| Code | `Features/Onboarding/` (`OnboardingViewModel`, `OnboardingView`, Landing / Location / Declined screens, `OnboardingPage`, `OnboardingMoon`, `OnboardingCopy`), `Services/Onboarding/` (store protocol + UserDefaults + in-memory). App root swaps onboarding for `LocationScreen`; `LocationViewModel.onboardingDidFinish(_:)` |
| Theme | `PrimaryButtonStyle` (56 pt amber capsule + glow), `TextLinkButtonStyle` (≥ 44 pt), `Theme.Fonts.infoNote` (15 pt, the HTML's info box), `Metrics.onboardingMargin` 28. `PhaseGlyph` takes an optional disc colour and glow size (card and compass unchanged) |
| A11y | Titles are headers; VoiceOver is told the screen changed on each step; buttons 56 / 52 / 44 pt and grow with text; pages scroll at AX sizes with the buttons after the content |
| Copy | The mockup's, as-is (placeholder), all in `OnboardingCopy.swift` |
| Tests | `OnboardingViewModelTests` (show/skip per condition incl. the flag; no prompt before the tap; Allow, Don't Allow, Got it, unanswered prompt, Search instead, relaunch after Search instead, Settings return authorized / still denied), `LocationViewModelOnboardingTests` (main screen after each outcome, cancel → empty), `OnboardingStoreTests` (persists; DEBUG reset). All on `FakeLocationService`: no test touches the system alert |
| Docs | DECISIONS.md "5.7 onboarding"; DESIGN-1.1.md §5 (two new rules + as-built), §7, §8; STATUS.md (5.5/5.6 deferred); ARCHITECTURE.md; CLAUDE.md counts |

**Checked:**
- **Build:** succeeds; the only warning is the existing, intentional `.attributed` one. **Tests:** 427 tests / 648 cases
  across 30 suites, all pass (iPhone 17 simulator, via Xcode), run again after the layout fix below.
- **Simulator (iPhone 17, fresh install):** `5.7-onboarding/` holds `1-landing`, `2-upsell`, `3-prompt`, `4-thats-okay`
  at default and AX5 (`-ax5-bottom` = scrolled to the buttons), plus `5-main-after-got-it` (default, AX5) and
  `6-search-instead` / `7-search-cancelled` (default). At default every screen's buttons are on screen without
  scrolling; at AX5 screens 1–4 scroll and every button was reached and tapped.
- **Found and fixed before commit:** the upsell title was cut to one line ("Find the moon from…") at default size;
  the page's min-height frame squeezed it. Content and buttons now always get their full height.

**Re-running onboarding:**
- It needs all three: no saved place, permission not determined, flag clear. Simplest: delete the app and reinstall.
- **Flag only (DEBUG builds):** launch with the argument `-resetOnboarding` (Xcode: Product › Scheme › Edit Scheme ›
  Run › Arguments, or `xcrun simctl launch booted com.t-alien.moonbeam-app -resetOnboarding`).
- **Location permission in the simulator:** `xcrun simctl privacy booted reset location com.t-alien.moonbeam-app`
  (or `xcrun simctl privacy booted reset all com.t-alien.moonbeam-app`). On a device: Settings › General › Transfer or
  Reset iPhone › Reset › Reset Location & Privacy, or delete and reinstall.
- **Saved place:** there's no reset for it; delete the app if one is saved.

**Review notes:**
- **The moon on the onboarding screens is fixed** (a waning gibbous, ~83% lit, as the HTML draws it), not tonight's
  phase. Want it live?
- **Allow runs a launch fix,** like any launch, so the detected city isn't saved as last-viewed (same as relaunching
  with location on today). The main screen's own Use my location does save it.
- **"That’s okay" body has no final period;** that's the mockup's copy, kept as-is.
- **AX5, not fixed (outside 5.7):** onboarding text scrolls under the clock with no edge effect (the main screen has
  one); the main screen's "a city" token is ~23 pt tall at default size, under 44 pt (5.3). Fix either?
- The system prompt's own button list scrolls at AX5 (iOS's alert, not ours).
- Xcode's run destination went to iPhone 17 for the build, tests and screenshots and is back on **T2 iPhone**.

---

## `3436f52` · Step 5.2 follow-up: smaller day period in rise/set times · **local**

**What changed** (one commit):

| Item | Change |
|---|---|
| Look | "PM" in Young Serif at 60% of the time (`Theme.Fonts.dayPeriod`, relative to `.title2`), same colour, on the baseline |
| How | `TimeText` (new) splits `Date.FormatStyle`'s attributed output at the `.amPM` field; no string matching |
| Locales | Last (en_US, ar_EG), first (ko_KR "오후 9:10"), none (en_GB, de_DE, ja_JP, zh_CN: nothing shrinks) |
| Unchanged | Digits, the zone abbreviation, VoiceOver labels, `time(_:in:)` |
| AX | Day period wraps under the digits (was cut off mid-build; fixed before commit) |
| Tests | Day-period runs per locale; card detail now carries `TimeText` |
| Docs | DECISIONS.md "Rise/set times: smaller day period"; DESIGN-1.1.md §3.2 as-built; STATUS.md; CLAUDE.md counts |

**Checked:**
- **Build:** succeeds with **one warning, on purpose**: `.attributed` is deprecated in iOS 18 (see review notes).
  **Tests:** 404 tests / 619 cases across 27 suites, all pass (iPhone 17 simulator, via Xcode).
- **Screenshots:** `5.2-ampm/`: Irvine and Sydney in the app at default and AX3. Findings: `ampm.md`.

**Review notes:**
- **The warning:** the replacement (`.attributedStyle`) tags runs with `DateFormatFieldAttribute`, which has no
  usable key from Swift here (no dynamic member, and subscripting by the type crashes the Swift 6.4 compiler).
  `.attributed` is the API that exposes the `.amPM` field you asked for. Keep it, or should I find another route?
- **Side effect:** Sydney's "GMT+10" now fits beside "8:53 AM" at default size (it used to wrap under it).
- Xcode's run destination went to iPhone 17 for the build and tests and is back on **T2 iPhone**.

---

## `dccda70` · Step 5.4 follow-up: live Moon marker is a mini phase glyph · **local**

**What changed** (one commit):

| Item | Change |
|---|---|
| Marker | The live Moon is the card's `PhaseGlyph` at 20 pt (was an 18 pt `moonLit` dot): same lit fraction, terminator, `moonLit` fill and glow |
| Phase | From the selected day's `MoonDay`, as on the card (`CompassViewModel.moonGlyph`) |
| Upright | Placed at azimuth − heading, never rotated; no arrow |
| Locked | Like the other targets: 22 pt, 4 pt `accent` ring, strong glow; pill stays "Moon · 275° W" |
| VoiceOver | Dial reads the Moon as "Moon now, west, 275 degrees"; rise/set unchanged |
| Tests | Spoken Moon entry; glyph follows the day's table (and clears with none) |
| Docs | DECISIONS.md "§11 Q4 revised"; DESIGN-1.1.md §3.3 + as-built + §11 Q4; STATUS.md; CLAUDE.md counts |

**Checked:**
- **Build:** clean, no warnings. **Tests:** 403 tests / 615 cases across 27 suites, all pass (iPhone 17 simulator, via Xcode).
- **Screenshots:** `5.4-moon-marker/`: moon up unlocked and locked on the Moon (previews with a fake heading;
  waning gibbous at 275°). Findings: `moon-marker.md`.

**Review notes:**
- **The lock's VoiceOver label is unchanged:** "Pointing at moon, 275 degrees west". Should it become
  "Pointing at the Moon now, west, 275 degrees" to match the dial?
- The marker shows **tonight's midnight phase** (the card's value), not this minute's; a few percent apart at most.
- Xcode's run destination went to iPhone 17 for the build and tests and is back on **T2 iPhone**.

---

## `5a9ce3c` · Madlib sentence: "Where will the moon be…", new breaks, default-size fit · **local**

**What changed** (one commit):

| Item | Change |
|---|---|
| Copy | "Where will the moon be [date] in [city]?" (was "Where can I find the moon…"); VoiceOver header to match |
| Lines | "Where will the moon" / "be 📅 [date]" / "in 📍 [city]?", forced; three lines' height still reserved |
| Fit, default size | `.large` only: all three lines share one scale, minimum **0.7×** (~19 pt); below that the line wraps at 0.7 |
| Fit, other sizes | No shrinking; text scales as before and long lines wrap, tokens between words |
| Attached | Icon to its token's first word (NBSP); "?" to the city (no space; no word joiner, see review notes) |
| VoiceOver | Order unchanged: sentence (header), then Date and Place buttons |
| Tests | `MadlibScaleTests` (clamp at 0.7, `.large` only across all sizes), formatter / view-model copy |
| Docs | DECISIONS.md new entry (old copy entry marked superseded); DESIGN-1.1.md §3.1a revision note + as-built; STATUS.md; CLAUDE.md counts |

**Checked:**
- **Build:** clean, no warnings. **Tests:** 401 tests / 613 cases across 27 suites, all pass (iPhone 17 simulator, via Xcode).
- **Screenshots:** `5.3-sentence-breaks/`: Irvine and Rancho Santa Margarita in the app at default and AX3; the
  2027 date as previews at default and AX3 (the date can only be picked in the calendar). Findings: `sentence-breaks.md`.

**Review notes:**
- **The rule now clamps instead of excluding:** a line that can't fit at 0.7 holds all three at 0.7 and wraps
  (5.3 fix 1 left it out of the scale). That follows "all three lines stay the same size"; say if you meant otherwise.
- **Token breaks off the default size:** at any size but `.large` a city can wrap between its words (was AX only),
  so with no shrinking it never breaks inside a word.
- **A word joiner before "?" hung the layout** of any line that had to shrink; removed. "?" can't wrap away from the
  city anyway.
- Xcode's run destination was your **T2 iPhone**; I switched to iPhone 17 for the build and tests and switched back.

---

## `e6aeffd` · Step 5.4: Design 1.1 compass restyle · **local**

**What changed** (one commit):

| Item | Change |
|---|---|
| Readout | "72° ENE", Young Serif 24, in a 40 pt slot (scales with `.title2`) |
| Dial | 220 pt; `dialTop` → `dialBottom` radial face, inner top highlight, drop shadow; 6 × 18 indicator at 12 o'clock |
| Marks | Tick dots every 15° (5 pt at N/E/S/W) in `tick` `#807075`; upright N/E/S/W, **N in accent**; ↑ / ↓ inside the rise / set dots |
| Live Moon | 18 pt `moonLit` dot, no arrow, "Moon" only in the lock pill (§11 Q4 as proposed) |
| Locked | Amber pill "Moonrise · 58° ENE" + glow; dot 22 pt with 4 pt ring + strong glow; dial halo. Dial doesn't move |
| Notes | `CompassNote`: amber-tint pill, "!" circle, footnote, ≤ 330 pt, for low accuracy, Precise, Nearby, location off, Far, aha line. Use Precise Location / Turn On Location are secondary buttons |
| Motion | Lock change eases 0.2 s; **Reduce Motion: no animation**. Marks still don't animate (no 359° → 0° spin) |
| Unchanged | Haptic per lock, sensors on/off, Far hides the dial, all copy and VoiceOver labels |
| Tests | `ThemeTests`: ticks ≥ 3:1 on `dialTop` too |
| Docs | DESIGN-1.1.md §3.3 as-built note; DECISIONS.md "5.4 compass restyle"; STATUS.md; DESIGN-REVIEW.md; ARCHITECTURE.md; COMPASS.md; CLAUDE.md counts |

**Checked:**
- **Build:** clean, no warnings. **Tests:** 398 tests / 604 cases across 27 suites, all pass (via Xcode).
- **Screenshots:** `5.4-compass/` (unlocked, locked, low accuracy, Precise off, Nearby, Far, location off;
  previews with a fake heading, since the simulator has no compass; plus the app with location off).
  Findings: `5.4-compass/5.4-compass.md`.

**Review notes:**
- **Uncommitted 5.4 work was already in the tree** (7:43–7:45 AM). I finished it rather than starting over.
  Fixed on top: the dial dropped ~11 pt on every lock (the pill grew its slot), the 260 pt AX dial was
  removed (5.5), and the "!" is now bold.
- **Low-accuracy heading is dimmed** (as since 4.x); the HTML shows it full strength. Change it?
- **Buttons are wider than short notes** (330 pt cap vs a one-line note). Accept, or match the note?
- **§11 Q4** (live Moon dot) is still "proposed". Built as proposed.
- **Check on device:** lock pill + haptic, marks moving smoothly as you turn, VoiceOver, Reduce Motion.

## `9eccab9` · Step 2.2 fix 4: recents narrow to the full query before type-ahead · **local**
## `54acb8f` · Step 5.3 fix 1: madlib lines share one scale · **local**
_Not written up in this report; see the commit messages._

---

## `01a6650` · Step 5.3: Design 1.1 madlib sentence (with §3.1a) · **local**

**What changed** (one commit; your §3.1a and DECISIONS.md 2026-10-01 edits are in it):

| Item | Change |
|---|---|
| Sentence | `Features/Location/MadlibSentence.swift`: "Where can I find the moon / 📅 tonight in / 📍 Los Angeles, CA?", always three lines |
| Lines | Each line: one line at full size → one line scaled to as little as 0.8 → wrap. Each keeps a full line's height (27 × 1.5, scaled), so the card doesn't move |
| Tokens | Date: "tonight" / "on Sat, Oct 3" / "…, 2027" → calendar. Place: `nameWithRegion` → search. Amber, underlined, icon held to the first word by a non-breaking space |
| Icons | `token.calendar` / `token.pin` custom symbols: the HTML's 1.7-stroke SVGs outlined (CoreGraphics), sized to its px beside 27 pt text |
| VoiceOver | Sentence (header), then "Date, tonight" and "Place, Los Angeles, C A" as **buttons**, in that order (synthetic children over the link text). Checked in the accessibility tree |
| No place | "tonight in" plain words, "📍 a city" token, **Use my location** as a secondary button (`Theme/SecondaryButtonStyle`). The last-viewed city stands in while the launch fix runs |
| Removed | The prompt, the search-field button, `DateControl` |
| Text | `Formatting/MadlibFormatter` (+ `DayLabelFormatter.spokenLabel`); spacing metrics in `Theme.Metrics` |
| Tests | `MadlibFormatterTests` (new suite), spoken token date, view-model token routing, no-place and stand-in |
| Docs | DESIGN-1.1.md as-built note under §3.1a; DECISIONS.md "5.3 madlib sentence"; ARCHITECTURE.md; DATE.md; STATUS.md; CLAUDE.md counts |

**Checked:**
- **Build:** clean, no warnings. **Tests:** 388 tests / 594 cases across 26 suites, all pass (iPhone 17 simulator, via Xcode).
- **Simulator:** screenshots in `design-1.1/5.3-*.png` (today, Oct 3, Sydney, London, long city, no place, AX3).
  Findings: `design-1.1/5.3-madlib.md`.

**Time zone (your report):** **present after 5.3.** Sydney shows GMT+10 (under the time), London GMT+1, Sydney River
ADT (both beside the time); 5.3 doesn't touch the card. A place in the phone's own zone shows none, by design
(§11 Q3). If you saw it missing for a far-away city, send me the city.

**Review notes:**
- **Search bug (not 5.3, not fixed):** the recent "Sydney, Australia" loaded **Sydney River, Nova Scotia**
  (`5.3-sydney-river-misresolve.png`). "Sydney NSW" → "Sydney, NSW" works. Step 2.2 resolve path; want a fix?
- **Line 1 shrinks to ~95%** at default size on the 402 pt iPhone 17 ("Where can I find the moon" is slightly too wide
  at 27 pt), so it reads a touch smaller than line 2. Accept, or drop the sentence to 26 pt?
- **No 📅 with no place:** "tonight" is plain words there (no place's calendar to pick in; §3.1's example has none).
- Underline is the system's; SwiftUI can't set 1.5 pt thickness or the 7 pt offset.
- `xcshareddata/xcodecloud/` is still untracked; left alone.

**Next:** 5.4 compass restyle.

---

## `cfd274a` · Step 5.2 fix 2: degrees in the rise/set VoiceOver labels · **local**

"Moonrise at 9:10 PM, east-northeast, 58 degrees"; with a zone: "… Sydney time, GMT+10, east-northeast, 56 degrees".
Same rounding as the visible "58° ENE" (`CompassFormatter.spokenDegrees`). Tests updated + `spokenDegrees` cases.
Checked in the accessibility tree.

---

## `b94ff8a` · Step 5.2 fix 1: rise/set times round to the nearest minute · **local**

**Yes, it truncated.** The engine gives LA 21:09:52 (Sep 30 rise) and 14:26:33 (Oct 3 set), and `Date.FormatStyle`
drops the seconds, so the card showed 9:09 / 2:26. `MoonTableFormatter.time` now rounds to the nearest minute, half
up (USNO's convention), giving 9:10 / 2:27. The spike table truncated too, so this predates 5.2. Engine values
and test tolerances unchanged. One test had a truncating expected string; it now goes through the formatter.
Your `DESIGN-REVIEW.md` status-bar edit is in this commit.

---

## `e948ea2` · Step 5.2: Design 1.1 moon card · **local**

**What changed** (one commit):

| Item | Change |
|---|---|
| Card | `Features/MoonTable/MoonCard.swift`: header (date label + ‹ › 32 pt raised circles in 44 pt hit areas), phase row, one hairline, rise/set columns with a centred divider. Values from the HTML |
| Header | "Today · Wed, Sep 30" on today, "Sat, Oct 3" otherwise (`DayLabelFormatter.cardLabel`). ‹ › and VoiceOver's adjustable stepping + announcements moved here from `DateControl` |
| Glyph | `PhaseGlyph` + `PhaseGlyphGeometry`: real lit fraction, elliptical terminator (`1 − 2k`), waxing lit right, waning left |
| Zone | Beside each time when the place's zone differs from the phone's (§11 Q3), sampled at that event; wraps under the time when it doesn't fit. The "Sydney · AEST" line and `timeZoneLabel` are gone |
| Model | `MoonTableViewModel` (replaces the spike VM), text from `Formatting/MoonTableFormatter` |
| Removed | `ContentView`, `SpikeMoonTableViewModel`, `SpikeMoonTableViewModelTests`. Previews use `Place.marVista` |
| Interim | `DateControl` only opens the calendar, until 5.3's date token |
| Theme | `Theme.Metrics` (hairline, 44 pt target, card radius/padding/gap, ‹ › size) |
| Tests | `MoonTableFormatterTests`, `MoonTableViewModelTests`, `PhaseGlyphGeometryTests` (lit area at 0/25/50/75/100%, waxing and waning), card label cases, per-event zone tests (incl. LA's fall-back day) |
| Docs | DECISIONS.md "5.2 moon card"; DESIGN-1.1.md §3.2 as-built note, `tick` → `#807075` in §2 table and §7 5.4; ARCHITECTURE.md; DATE.md; STATUS.md; CLAUDE.md counts |

**Checked:**
- **Build:** clean, no warnings. **Tests:** 371 tests / 568 cases across 25 suites, all pass (iPhone 17 simulator, via Xcode).
- **Simulator:** screenshots in `design-1.1/` (LA today, LA Oct 3 with no moonrise, Sydney with the zone shown).
  Findings: `design-1.1/5.2-moon-card.md`.

**Review notes:**
- **Zone wraps under the time** at default size (column ~145 pt; "11:13 PM GMT+10" ~165 pt). That's the §3.2
  fallback, but it'll be the norm. Accept, or adjust?
- **One hairline**, as the HTML, not the two that §3.2's wording implies.
- **VoiceOver** keeps the spike's wording without degrees (§3.2 rule vs its example). Easy to add.
- **For 5.4:** `tick` → `#807075` (3.15:1 on `dialTop`, 3.64:1 on `dialBottom`). §2 table updated and marked
  "Set in 5.4"; code unchanged until then.
- `docs/DESIGN-REVIEW.md` (your status-bar edit) is still uncommitted; I left it out as it isn't mine.
  `xcshareddata/xcodecloud/` is still untracked.
- The `design-1.1/` folder (created this time) holds 5.2's findings and screenshots; 5.1's screenshot stays in `step-5/`.

**Next:** 5.3 madlib sentence.

---

## `c203caa` · Step 5.1: Design 1.1 theme · **local**

**What changed** (one commit; the uncommitted doc changes and `design/1.1/` are in it, as asked):

| Item | Change |
|---|---|
| Tokens | `Theme/Theme.swift`: `Theme.Colors` (all §2 colors, spec names), `Theme.Fonts` (the §2 type scale, every size `relativeTo:` a text style; dial letters capped at 17, ↑/↓ fixed 14), `Theme.FontName` (PostScript names). `nonisolated`, since the app defaults to main-actor isolation |
| Fonts | `Resources/Fonts/`: Young Serif (google/fonts) and Nunito Sans Regular / SemiBold / Bold (static TTFs from googlefonts/NunitoSans), plus both OFL texts. Listed in `UIAppFonts` |
| Background | `Theme/ScreenBackground.swift`: `bg` plus the top glow (`accent` 8% → 0, 520 × 420 ellipse, top −120, CSS `closest-side`), read from the HTML. Behind `LocationScreen` |
| Status bar | iOS 26: solid `bg` backing, replacing 4.15's `.bar` material. iOS 27: the soft edge effect is unchanged (§2) |
| Forced dark | `UIUserInterfaceStyle` = `Dark` in Info.plist (also covers sheets and launch) |
| Accent | `AccentColor` asset = `#F2C27B`, so system controls are amber |
| App defaults | App root: `.font(Theme.Fonts.body)` + `.foregroundStyle(textPrimary)`, so unstyled text and sheets pick up the theme (§6) |
| Tests | `ThemeTests` (3 tests / 12 cases): each font registers (`UIFont(name:)`), and the §2 contrast table matches the hex values to 0.1 and passes AA |
| Docs | ARCHITECTURE.md §2 tree + §8 fonts row; CLAUDE.md test counts; DECISIONS.md "5.1 theme"; DESIGN-1.1.md `tick` contrast note; STATUS.md |

**Checked:**
- **Tests:** 351 tests / 516 cases, all pass, on the iPhone 17 simulator (via Xcode). `xcodebuild test` from the
  agent shell compiled but couldn't launch the test runner (sandbox: "Pseudo Terminal Setup Error"), so the run
  went through Xcode's test action. Xcode's run destination had been set to a device, so its first runs used a stale
  test bundle; switching it to iPhone 17 fixed that.
- **Simulator (iOS 27):** `step-5/5.1-simulator.png`. Nunito Sans renders, the background and glow are faint, as
  designed, and everything is dark. (SwiftUI previews skip the app root, so they still show SF.)
- **Not checked:** the iOS 26 solid status bar backing on a device (the simulator here is iOS 27).

**Review notes:**
- **Findings folder missing:** `.agent-reports/design-1.1/` (findings + screenshots) doesn't exist on this Mac.
  I built from DESIGN-1.1.md and the HTML. If it's somewhere else, point me to it and I'll check 5.1 against it.
- **`tick` contrast:** 3.46:1 on `dialBottom` (the rim) but **2.997:1 on `dialTop`**, just under 3:1. I didn't
  change the token. It's fine as long as ticks stay near the rim; noted in DESIGN-1.1.md for 5.4 and the a11y pass.
- **Visible side effect:** the ‹ › chevrons and other plain-style buttons are now cream (`textPrimary`), not
  system tint, because of the root foreground style. That matches the spec's ‹ › glyph color; drop the root
  `.foregroundStyle` if you'd rather keep tint until each step styles them.
- **Glow vs solid status bar (iOS 26):** the design draws a solid 54 pt `bg` bar over the glow too, so the glow is cut
  at the status bar edge. At 8% it should be invisible, but check it on device.
- **Not done in 5.1 (on purpose):** spacing/radius tokens (each step adds the ones it uses), restyling any view.
- `moonbeam-app.xcodeproj/xcshareddata/xcodecloud/` is still untracked. It isn't mine, so I left it out.

**Next:** 5.2 moon card.
# Chunk 2c test confirmation (Tessa, 2026-10-12)

Tessa ran the full suite twice in Terminal after Chunk 2c. Both runs passed: **754 tests in 59 suites**, `TEST SUCCEEDED`; the first took 36.440 seconds and the second 37.632 seconds.

## App Store framed screenshots — 2026-10-17
Created five framed exports from the supplied iPhone 17 Pro captures; originals unchanged. Dark background, phone frame, identical 9:41 time, captions below. Used compass for main and city prompt for search without location, as confirmed by user. City search retains its captured keyboard. No app code, tests, or docs changed; no commits.

Final Figma: https://www.figma.com/design/9NbClhK0eSgA2suqplUTzn
All final PNGs are 1320 × 2868, RGB without alpha:
- output/app-store-screenshots/framed/01-onboarding.png
- output/app-store-screenshots/framed/02-main.png
- output/app-store-screenshots/framed/03-date-picker.png
- output/app-store-screenshots/framed/04-city-search.png
- output/app-store-screenshots/framed/05-search-without-location.png
Contact sheet: output/app-store-screenshots/framed/contact-sheet.png — 1650 × 717.
ZIP: output/app-store-screenshots/hello-luna-app-store-pngs.zip
SVGs in framed/ are initial import sources; Figma and final PNGs use Libre Baskerville Bold captions after correcting import font substitution.

## User Figma export added — 2026-10-17
Imported the five PNGs from the user-provided Downloads ZIP into output/app-store-screenshots/app-store-ready/, with clear numbered filenames. Verified each is 1320 × 2868; flattened alpha where present for App Store upload. Earlier framed exports retained.
- 01-onboarding-landing.png — 1320 × 2868
- 02-main-screen.png — 1320 × 2868
- 03-date-picker.png — 1320 × 2868
- 04-city-search.png — 1320 × 2868
- 05-search-without-location.png — 1320 × 2868
