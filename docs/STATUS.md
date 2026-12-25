# Status & Handoff

_Static title and card, 2026-12-25 (branch `claude/project-thread-9rnu0a`): COMPASS-1.1.md §9.22. All tests pass on iOS 27.0 (`PlaceChangeLayoutTests` only when run alone); on 27.2 the three suites below still fail as they did before. Before/after screens compared pixel by pixel. Next: Tessa on the phone._

_Compass eases between days, 2026-12-25 (branch `claude/project-thread-9rnu0a`): COMPASS-1.1.md §9.21. 9 new tests; filmed in the simulator. Full suite: everything passes on iOS 27.0 or 27.2, but `SentenceTokenTests` fails on the iOS 27.2 simulator with or without this change, and `PlaceChangeLayoutTests` is flaky on a busy Mac (also without it). Next: Tessa on the phone; Reduce Motion not checked by eye._

_Last night's moon, built and tested on the Mac, 2026-12-24 (branch `claude/project-thread-9rnu0a`, which includes `claude/relaxed-johnson-azxkl1`): the after-midnight, weekday-label, slide, passed-moonrise and lock-error work now compiles, and all 1,078 tests pass. Fixed "Set for today" showing above the LIVE line on a no-moonrise day (DAY-TRIP.md §4e). New Debug launch state `-screenState lastNight`. The `SentenceTokenTests` accessibility-tree failures are a simulator setting, not the app: they pass with accessibility enabled on the simulator. Next: Tessa on the phone after midnight, including the slide and Reduce Motion._

_Weekday labels and the slide to last night's card, 2026-12-25 (branch `claude/relaxed-johnson-azxkl1`, which now includes `claude/youthful-darwin-8q98xy`): DAY-TRIP.md §4d. Four tests added or extended in `LastNightMoonTests`; label tests updated. **Not built or tested** (no Xcode in the cloud session). Next: full suite; on the phone after midnight, check the slide from the dialog and from the LIVE line, that the compass stays put, and Reduce Motion._

_Lock shows its possible error, 2026-12-25 (branch `claude/relaxed-johnson-azxkl1`): "Moon · 71° ENE, ±18°" on the lock pill and pinned bar, spoken as "give or take 18 degrees" (COMPASS.md §1, DECISIONS.md). 2 new tests, 3 updated. **Not built or tested** (no Xcode in the cloud session). Next: full suite; check the longer pill and pinned bar on the SE and at AX sizes; compare with Apple's Compass on the phone._

_Passed moonrise doesn't lock, 2026-12-23 (branch `claude/relaxed-johnson-azxkl1`): once the moon is up from today's moonrise, the compass no longer locks onto Moonrise and dims its dot (COMPASS.md §1, DECISIONS.md). 5 new tests, 3 existing ones moved to a Moonset lock. **Not built or tested:** written in a Linux cloud session with no Xcode. Next: run the suite, check the dimmed dot on the phone, and compare the heading with Up now while pointing at the moon (possible compass error, open)._

_Set labels, 2026-12-22 (not built): Tessa built 4d3d62f on the phone; the trip's set now shows correctly (Dec 23 → 7:45 AM, Dec 24 → 8:37 AM), but every later-day card said "Sets tomorrow". Now "↓ Sets tomorrow" only on today (also the live "↓ Sets" while the moon is up), "↓ Sets Thu" on other days. Tests updated in `MoonTableTripTests`, `UpNowFormatterTests`. **Not compiled here.**_

_Day-card edge cases, 2026-12-12 (not built): from Tessa's Irvine testing (sent from her other chat). Built: "tonight" only for a rise before 5 AM, else "Rises tomorrow"; footnote no longer repeats the next rise, no "No moonrise today"; the set column shows the set after the day's rise ("↓ Sets tomorrow"), the compass's moonset target follows it; the header names a principal phase on the day. New `MoonTableTripTests`; Up now, voice, edge-case and count tests updated. **Not compiled or run.** Planned, needs decisions: today showing last night's trip (DAY-TRIP.md §4)._

_1.1 (12) tests, 2026-11-26: Tessa's full ⌘U run shows only the known failures (26 `SentenceTokenTests` accessibility-tree lookups; `PlaceChangeLayoutTests` blank-ink timing). No map or card test failed. Next: archive and upload._

_TestFlight **1.1** (12) prepared, 2026-11-26 (version 1.0 → 1.1: 1.0 is live; DECISIONS.md). First prepared 2026-11-25: Tessa approved the map on the phone. Build number 11 → 12 (app target); notes and What to Test in `docs/TESTFLIGHT-BUILD-12.md`. Not done from the cloud: test runs, Release build, archive and upload (Tessa, on the Mac; checklist in that doc)._

_6.1i, 2026-11-25 (not built): Tessa likes the button column. Follow me wasn't on by default: the far-from-place check now ignores zoomed-out cameras (>20 km) MapKit reports while finding you. Switching to 3D now goes straight to look along; the 3D overview hints at the binoculars._

_6.1h map buttons, 2026-11-25 (not built): Tessa's screenshots show the freeze fix working (3D look-along at ~300 ft) but the top bar overlapping. Follow me, turn-with-phone and look-along moved to a round-button column at the map's top left; the bar keeps the style switch and Done._

_6.1g freeze fix, 2026-11-25 (not built): Tessa's map froze in 3D after 6.1f and couldn't leave it. Heading now republishes only per whole degree, camera state is unobserved, turning waits for the camera to settle (300 ms), steps 3°, no animation. Not reproduced here. Next: Tessa retries 3D with turning on._

_6.1f turn and lock at any spot, 2026-11-25 (not built): drag or tap to stand anywhere; the map keeps turning with the phone and locking there. The map runs its own heading session (compass paused while the sheet is open), turns the camera in 2° steps away from your location, and a toolbar toggle turns turning off/on. Tap while looking along re-aims from there. Tests reworked around phone readings. **Not compiled or run.** Watch: compass entrance after closing the map; turning vs dragging._

_6.3b look along, 2026-11-25 (not built): Tessa found 6.2–6.3 working but the view "pretty high up", and missed dragging the pin. Now the stand point is the ground under the camera's eye, so dragging moves it; camera 250 m (was 600); a legend note gives the real eye height ("Seen from about 140 ft up · drag to move"). Tests updated. **Not compiled or run.** Next: Tessa's check on the phone._

_6.2–6.3 map 3D and look along, 2026-11-24 (not built): the style switch now reads Satellite / Explore / 3D (realistic elevation, tilts to 60°, pitch control). In 3D a binoculars button looks along the selected line from the pin (600 m, 80°); the pin freezes meanwhile; Moonrise/Moonset re-aims; Follow me, the button or leaving 3D ends it. Tests added to `MoonMapViewModelTests`. **Not compiled or run.** Earlier: 6.1d–e confirmed working on the phone. Next: Tessa tries 3D, then look along; then the moon's path (parked) or polish._

_6.1d–e builds and runs on Tessa's phone, 2026-11-24, after two fixes: `tag(_:)` renamed `lineTag(_:)` (clashed with `View.tag`), and `.annotationTitles(.hidden)` moved from the `Map` onto the `Annotation` (it's a MapContent modifier). Map test suites not yet run on the Mac; feel of lock, haptic and tags not yet reported. Next: Tessa's notes on the feel, then 6.2 (3D)._

_6.1d–e map feedback, 2026-11-24 (not built): Tessa's 6.1c build worked on the phone (pin and lines correct). Now: Follow me on by default (back to the place if over 50 km away), Moonrise/Moonset selection from the legend cells and line tags, a tag on each line near the pin, lock while turning with the compass rules (heavy haptic, line amber) and turn hints. Tests updated and added in `MoonMapViewModelTests` and `BearingLineTests`. **Not compiled or run.** Next: Tessa builds and tries it on the phone; then 6.2 (3D). Parked: the moon's path at any time._

_6.1b–c map sheet, 2026-11-24 (not built): tapping the card's Moonrise or Moonset cell opens a satellite map sheet (`Features/Map/MoonMapView`) with a fixed centre pin, the rise and set lines from it (the tapped one amber and thicker), a legend card with times and bearings, a Satellite/Explore switch, Follow me (heading-up, shown only with location allowed) and a no-connection note. `MoonMapViewModel` holds the state; `MoonTableViewModel.shownRise/shownSet` and `CompassViewModel.currentPass` supply the card's own events. New tests: `MoonMapViewModelTests`, `LocationViewModelMapTests`. **Not compiled or run**: cloud session, no Xcode. Next: Tessa builds, runs these suites and the full suite, and tries it on the phone; check the pin sits exactly on the map's centre and that the cell taps don't upset `MoonCardAccessibilityTests`/`SentenceTokenTests`. Then 6.2 (3D)._

_6.1a bearing line, 2026-11-24 (not built): `Features/Map/BearingLine.swift` gives the end of a 30 km great-circle line from a start point at a bearing (MAP.md §3.4), with `BearingLineTests` (known points, antimeridian, longitude wrap, round trip against independent haversine and initial-bearing formulas). Formula sanity-checked in Python; Tessa ran `BearingLineTests` on her Mac 2026-11-24: **pass**. Tessa's answers recorded: entry is the rise/set cells, 30 km lines, satellite by default with Explore. Next: 6.1b, `MoonMapViewModel` with tests._

_6.x map planned, 2026-11-24 (docs only): `docs/MAP.md` specifies a map sheet with the selected day's rise/set bearing lines from a fixed centre "stand here" pin, follow-me heading-up, an offline state, then a 3D toggle (6.2) and a "look along the line" camera (6.3), tried in sequence on the phone. PRODUCT.md feature table and NFR3 updated; DECISIONS.md entry added. Open: entry button placement, line length (30 km), default map style, copy. No code, build or test run (cloud session, no Xcode). Next: 6.1a, `BearingLine` maths and `MoonMapViewModel` with tests._

_5.15 status bar scrim, 2026-10-17 (not pushed): the main screen now fades content under the status bar. `StatusBarScrim` (`Theme/StatusBarScrim.swift`, `.statusBarScrim()`) is a `Theme.Colors.bg` → clear gradient, top safe area + 24 pt, with opacity 0 → 1 over the first 40 pt of scroll. It ignores touches, and the same modifier can go on other scrolling screens. Timing and colour choices are in DECISIONS.md. Verified on iPhone 18 Pro Max at default and AX5, with before/after shots (`.agent-reports/5.15-scrim/`). It showed on the first run, the area below the scrim band is unchanged, and Reduce Motion matches. New `StatusBarScrimTests` 5/5; full suite **1697: 1671 pass**, 25 known `SentenceTokenTests` + `PlaceChangeLayoutTests` timing (passes alone). Not decided/not built: the compass pill/accuracy banner overlap at AX sizes (STEP-5.15 "Related")._

_5.14 cat motion — closed, 2026-10-16 (documentation only): the ready-to-look retune (§5.2, `a7d3941`) and the landing retune (§5.3 and §5.5, `e9a96bf` + `1e9bc53`) are **done**. Tessa verified both on her phone on 2026-10-16: tail and ear feel, the whole-tail bend, the landing look-around and frame pacing. Reduce Motion and VoiceOver were not re-checked on device (the still pose is covered by tests). The landing tail's final values are the 1.40 s second pass (±11.7°, flex 1.00, lag 0.44). **Remaining 5.14 work:** only the declined-screen load-in (STEP-5.14 §2, 5.14.2), which waits on the 5.13 search/cancel design. No code, build or test runs; no install, push or upload._

_5.14 §5.5 Run 3, landing tail second pass, 2026-10-16 (`1e9bc53`, not pushed): the landing tail constants are now 1.40 s, 0/±11.7°, flex 1.00, lag 0.44 (STEP-5.14 §5.3). Nothing else changed. With even weights and a 44% lag, the tip's net swing peaks near ±5.7°: a ripple, not a wide sweep (flagged for Tessa). No seams at the extremes (max single-joint turn 1.67°). Idle starts at rest with no jump (the t 0 frame equals the still). Focused **90/90**; full suite **1572: 1546 pass**, 25 known `SentenceTokenTests` plus `LocationScreenScrolling` SE AX1 (passes alone). Build succeeds. Next: phone feel. No install, push or upload. Report: `.agent-reports/5.14-retune-landing-2/findings.md`._

_5.14 §5.4 Run 2, landing retune, 2026-10-16 (`e9a96bf`, not pushed): the landing's searching cat now sways a bending vector tail (Run 1's `IllustrationTailBend`, 7 masked bands of the existing slice, §5.1's landing geometry, flex 0.80, lag 0.15, 0/+13.8/0/−13.8/0° over 4.05 s). The head/paw layer looks gently left and right (−3.2/+3.3° over 9.30 s about (237, 268)), per STEP-5.14 §5.3. Joints hold rest until their lag passes, so the loop still starts at rest as the entrance lands (DECISIONS.md). No seams at the extreme poses; still residual max 19/255 on the outline. Focused **82/82**; full suite **1564: 1538 pass**, 25 known `SentenceTokenTests` plus `PlaceChangeLayoutTests` blank-ink (passes alone). Build succeeds. Simulator: SE 3 default fits Get started above the fold; xxxLarge, AX3 and AX4 (art hidden) look right; 12 s entrance recording. Reduce Motion not observed in the simulator (toggle didn't apply; tests cover the still). Frame cost not measured. Next: phone feel, Reduce Motion and VoiceOver on device. No install, push or upload. Report: `.agent-reports/5.14-retune-landing/findings.md`._

_5.14 §5.4 Run 1, ready-to-look retune, 2026-10-16 (`a7d3941`, not pushed): permission-off's ear now flicks to −21° over 5.35 s, and the tail bends: 7 nested raster bands of `rtl-tail.png`, flex 0.95, lag 0.30, base swing 0/+20/0/−15/0° over 2.25 s, per STEP-5.14 §5.1–5.2. Flex 0 / lag 0 reproduces the old rigid swing (tested); Reduce Motion keeps every joint at identity. Each band clears its rect before drawing, so the overlap doesn't double the tail base's translucent alpha. No gaps at the extreme poses; one-row outline residual (23 px, max 37/255) flagged for phone review. Focused **86/86**; full suite **1543: 1514 pass**, 25 known `SentenceTokenTests` plus 4 newly seen (`LocationScreenScrollingTests` ×3, `PlaceChangeLayoutTests` blank-ink) that pass alone. Build succeeds. Frame cost not measured. Next: Run 2 (landing retune), phone feel check. No install, push or upload. Report: `.agent-reports/5.14-retune-rtl/findings.md`._

_5.14 ready-to-look, 2026-10-16 (`ff355b0`, not pushed): permission off (launch and explicit) now uses the 1k ready-to-look cat in place of the telescope. Supplied `rtl-*` rasters at native size, vector disc, nested breath → head → ear plus tail on independent loops; 1h's star is kept at (370, 118) per Tessa. The halo is hidden, following the source's `display="none"` (Tessa to confirm). Build succeeds. Focused suites **210/210 pass** (Xcode, iPhone 17). Full suite **1528 cases: 1502 pass, 26 fail**, all pre-existing and outside this change: 25 `SentenceTokenTests` accessibility-tree lookups (also fail alone; failed identically on clean HEAD in 5.14.0) and one `PlaceChangeLayoutTests` timing bound (passes alone). Simulator stills (iPhone 17, SE 3, xxxLarge) and a 16 s idle recording look right. Next: Reduce Motion, VoiceOver and phone checks; the halo and star placement need Tessa's call. No install, push or upload. Report: `.agent-reports/5.14-ready-to-look/findings.md`._

_5.14.0 test update, 2026-10-16 (Tessa ran the commands in Terminal; the agent runner had stalled): after `build-for-testing`, the six focused suites pass (`test-without-building`). Full suite: 894 tests, 28 issues, none attributable to 5.14.0 except one stale assertion: landing at AX5 on iPhone 17 no longer needs a scroll range (cat hidden at AX4+), so `AccessibilityFlowLayoutTests` now requires overflow for the landing only on the small phone (test-only edit); Accessibility flow, landing and illustration-spec suites then pass (11 tests). The other 27 issues are not 5.14.0: `SentenceTokenTests` (26) fails identically on a clean `git archive HEAD` copy from the command line (accessibility-tree lookups; passed 891/891 in Xcode, so likely a CLI/Xcode environment difference; run from Xcode to confirm), and one `PlaceChangeLayoutTests` timing bound failed only under full-suite load (passes alone). Still outstanding: visual checks (iPhone 17/SE 3 default, large text, AX4+, Reduce Motion), VoiceOver order, recording. Uncommitted; no install, push or upload. Logs: `.agent-reports/5.14.0/`._

_5.14.0 implemented, verification checkpoint 2026-10-16: landing moon replaced by five full-canvas D2 searching
vector layers in the shared illustration renderer. Only shared halo/disc breathing and calm 1a tail sway run; the
head/paw remain still. Motion begins after the first 300 ms load-in, stops off-screen/in background, and is absent
under Reduce Motion. Layout uses 240 × 312, steps down for large text, and hides at AX4+. Project build succeeds and
file diagnostics are clean. Xcode's focused test action stalled twice (ten-minute cutoff, then bounded retry), so no
full suite was run; preview rendering also cancelled before producing a frame. Required iPhone 17/SE 3, large-text,
AX4+, Reduce Motion, VoiceOver and recording checks remain. No install, push or upload. Details:
`docs/STEP-5.14-ONBOARDING-CAT-AND-LOAD-IN.md` and `.agent-reports/5.14.0-findings.md`._

_5.14 prompt prepared, 2026-10-16: `docs/STEP-5.14-ONBOARDING-CAT-AND-LOAD-IN.md` now distinguishes completed
5.14.1 from remaining work and includes bounded agent prompts. Next: vector searching cat on the landing;
then 1k ready-to-look permission-off art. Declined-screen load-in stays held for Tessa's search/cancel design.
Sleeping-cat placement is not inferred from the still handoff. Documentation only; no new app build/test run._

_5.13.4 closed, 2026-10-16 at Tessa’s request. Implementation `959053d`; saved Xcode result independently verified: 891 tests / 1515 cases pass. No phone verification/install or push claimed. Continue remaining 5.14 in a new chat using `.agent-reports/5.14-handoff.md`; keep search-flow design and housekeeping separate._

_5.13.4 complete, 2026-10-16 (`959053d`, not pushed): sentence date/place tokens are real buttons over native text-layout fragments, retain the shared 100 ms press feedback, and expose ≥44 pt targets without changing wrapping. VoiceOver uses the visible buttons; the drift-test allowlist is gone. Focused 28/28 and full suite 891 tests / 1515 cases pass. Default and AX5 previews reviewed; physical-phone tap/VoiceOver check remains. Report: `.agent-reports/5.13.4/findings.md`._

_5.5 closed, 2026-10-16: Tessa accepted the accessibility work and asked to close it out. 5.5a–5.5d are off the active queue. Latest validation: 889 tests / 1490 cases pass, plus 12 focused onboarding reachability cases. Device checklist retained as reference; no separate agent-performed device pass claimed. Remaining separate work: 5.13.4 sentence-token tap targets/feedback; 5.14 cat and remaining onboarding animation; search-flow design stays with Tessa. Details: `docs/STEP-5.5-ACCESSIBILITY.md`._

_5.5d simulator checkpoint, 2026-10-16: 40 hosted AX flow cases reviewed across onboarding, all four failures, calendar/search and searching/First Ask loaders at both phone dimensions. No new product-code defect found. Native controls also receive UIKit large-text traits. Full suite 889 tests / 1490 cases pass; 12 focused onboarding reachability cases pass. VoiceOver/Reduce Motion source wiring reviewed; physical-device spoken focus, motion, keyboard/sheet gestures and compass Large Content Viewer remain. Keep 5.5d open for device sign-off. Checklist: `.agent-reports/5.5d/findings.md`._

_5.5c, 2026-10-16: AX compass keeps a width-safe 260 pt face target (233 pt on SE), wrapped lock readout reserves its own height, letters cap at 17 screen points with Large Content Viewer. Existing pinned-summary visibility rule retained and full-screen scroll checks pass. Full suite 885 tests / 1450 cases pass. Next: 5.5d whole-flow and device accessibility review. Report: `.agent-reports/5.5c/findings.md`._

_5.5b, 2026-10-16: nine edge-case scenarios reviewed at both widths, default + AX1–AX5, and nine lock checks. AX guidance no longer reserves empty space; zone labels follow the complete time. SE connector fit rule retained. Full suite 883 tests / 1441 cases pass; test-only compass frame timing repair `cca3cb0`. Tessa confirmed scrolling on device. Next: 5.5c. Report: `.agent-reports/5.5b/findings.md`._

_5.5a.1 scrolling follow-up, 2026-10-16: fixed main-screen content constrained to one viewport, which prevented scrolling to enlarged text. Full-screen tests reproduced all six AX1/3/5 failures; six reachability plus two prompt-transition cases now pass. Full suite 881 tests / 1324 cases pass. No phone installation. Report: `.agent-reports/5.5a/scrolling-followup.md`._

_5.5a first card pass, 2026-10-16: AX glyph/text/controls reflow, 60 pt equal day buttons, locale-ordered time/day-period rows, natural status height. Full suite 879 tests / 1316 cases pass. Card renders reviewed at both phone widths, standard + AX1/2/3/5; phone, scrolling and VoiceOver checks pending. Next: 5.5b. See `docs/STEP-5.5-ACCESSIBILITY.md` and `.agent-reports/5.5a/findings.md`._

_5.13.3e follow-up, 2026-10-16 (approved for commit): fixed calendar sheet collapsing on scroll by sizing from content height plus navigation inset. Full suite in Xcode: 878 tests / 1307 cases pass. Large-text iPhone 17 and SE3 simulator checks show the complete month; full matrix, overflowing-scroll and physical phone review remain. Report: `.agent-reports/5.13.3e/scroll-height-followup.md`._

_Build 5.13.3c, 2026-10-15 (`5b80b71` + follow-up; not pushed): the calendar sheet's Today, Cancel and Done are back on the system style ("Tod…" fixed); the drift test requires toolbar buttons to have no custom style. Full suite 1301/1301. Open for Tessa: disabled Today looks enabled (root foreground style, same in build 10); the headline overlaps at AX sizes; the SE's calendar sheet is clipped._

_Build 5.13.3 done, 2026-10-15 (`7090bc0` part 2b, part 3 in the next commit; not pushed; STEP-5.13 §4): dialog Close → `.inline`, guide row → `.row`, ‹ › hold 100 ms; `ButtonStyleDriftTests` fails if any Button lacks a shared style (sentence tokens allowlisted until 5.13.4). Full suite in Xcode (iPhone 17) 1301/1301. Phone check pending: guide row press vs the ring swap._

_Build 5.14.1, 2026-10-15 (STEP-5.14 §2, not pushed): landing and upsell load in with `ContentLoadIn` by block index (`.index(n)`); between screens the old page fades out in 0.2 s, then the new one loads in; `ScreenChanged` 150 ms after the swap. "That's okay for now", copy and buttons unchanged; no cat yet. Full suite in Xcode (iPhone 17) 1298/1298. Simulator recordings in `.agent-reports/5.14.1/` (the T2 can't be recorded from the agent). Phone check pending (VoiceOver focus, feel)._

_Build 5.13.3 parts 1-2, 2026-10-15 (`98f1d93`, `7b03608`, not pushed; STEP-5.13 §4): the shared pressed look is held ≥ 100 ms (`PressHold`); the search and calendar sheets' controls are on the new shared `.inline` / `.row` styles; debug tools were already on `.textLink`. Full suite in Xcode (iPhone 17) 1293/1293. Paused for Tessa: the sentence tokens are Text links, not Buttons (approach?); the dialog Close and compass guide row are `.plain`; the ‹ › hold is 90 ms. Part 3 (drift test) after those. Phone check pending._

_TestFlight 0.1 (10) prepared, 2026-10-14 (`c205672`, `docs/TESTFLIGHT-BUILD-10.md`): build 9 → 10, version stays 0.1. Full suite in Xcode (iPhone 17) 1287/1287; Release build succeeds with one new warning vs build 9 (`LocationScreen.swift:348`, from `45c2717`); bundle checks pass (Moon Signal, iOS 26.0, privacy manifest, encryption false, DEBUG code out, TestFlight tools in). Not archived or uploaded (Tessa's). Compass simplification and dynamic sizing done; telescope correction and 5.5 still pending._

_Test deflake, 2026-10-14 (`060523f`): the 3 flaky `CompassEntranceTests` (the "already failing" note below) are fixed in the tests only: `EntranceSleeper.isWaiting`, and the `settle` helper no longer fires the stale heading wait. Full suite 3x in Xcode: 1287/1287 each. No app code changed._

_Build 5.12b.3b, 2026-10-14 (LOCATION-OFF-FLOW.md §5.1, §5.2, §3.3): location off ↔ on swap. Part 1 confirmed §5.1's cause, plus one correction: the bottom bar's animation leaked into the swap. Part 2: off to on, the block is held (not interactive) until the dial's entrance is past waiting, then one crossfade, with 0 empty frames (was 13). On to off: the dial out 200 ms, then the block in 300 ms with its rise (was a 13-frame crossfade). VoiceOver focus moves: Maybe later → row, row → S1 body, location on → dial. Focused tests 212/212 pass in Xcode; full suite not run; 3 CompassEntranceTests were already failing (a test race). Evidence: `.agent-reports/5.12b.3b-swap/`. Open for Tessa: phone check of both swaps and the three VoiceOver moves; the phone's on-to-off order in `location_on_off.mov`, which isn't reproduced here._

_Step 5.12b.3a part 1, 2026-10-13 (LOCATION-OFF-FLOW.md §5.3): S1 now sits inside the row's outlined card (`LocationOffCard`, one container; ghost 180 pt; no title; 381 pt expanded, 78 pt collapsed on iPhone 17). Plain swap still; before-recording shows a 1-frame cut each way. Focused tests 152/152 pass. Evidence: `.agent-reports/5.12b.3a-container/`. Next: part 2, the collapse/expand transition._

_Step 5.12b.2, 2026-10-13 (LOCATION-OFF-FLOW.md §3): the location-off guide row is real. `LocationOffGuide` gives S2–S6 (today only; 3 h / 60 min / under-a-minute / +15 min; this pass's rise; after-midnight rise) on the card's 60 s clock with the card's minute rounding; `CompassGuideRow` draws them with the prepared calico PNGs (sleeping S2, searching S3–S6). DEBUG `-screenState locationGuide.s2…s6`. Focused tests 251/251 pass in Xcode; full suite not run. Evidence: `.agent-reports/5.12b.2-row/`. Not built: §3.3 VoiceOver focus moves (with 5.12b.3). Next: 5.12b.3 transitions._

_Step 5.12b.1b, 2026-10-13 (LOCATION-OFF-FLOW.md §8): PREVIEW is a plain gray word (no pill, stops at `.xxxLarge`); S1 has no title; the ghost arc goes via south north of the equator, via north south of it; no rise and no set means no marker. Focused tests 136/136 pass in Xcode._

_Step 5.12b.1a, 2026-10-13 (DECISIONS "5.12b.1 follow-up"; `docs/LOCATION-OFF-FLOW.md` §2): the S1 ghost is now the handoff's plain ring (ring, solid clockwise rise→set arc with end dots, moon marker at the live moon or the arc's midpoint, N, fixed tick), drawn for this from `CompassGhostGeometry`, not the live dial. PREVIEW is Nunito Sans SemiBold, caps. Loop, still frame, gating and row unchanged. Focused tests 172/172 pass in Xcode; full suite not run. Evidence: `.agent-reports/5.12b.1a-ghost/`. Open for Tessa: southern-hemisphere arc direction, pill size at AX3, the moon marker on a no-rise/set day. Next: 5.12b.2._

_Step 5.12b.1, 2026-10-13 (`f6743b3`, not pushed; `docs/LOCATION-OFF-FLOW.md` §2, §4): location off now shows S1, a ghosted copy of the live dial (210 pt, 0.42, blur 1.2, 12 s turn, still under Reduce Motion), PREVIEW pill, "Your moon compass is ready" + Tessa's body, Turn On Location and Maybe later. Maybe later sets `locationPromptDismissed` (OnboardingStore; cleared on grant and by the DEBUG resets) and shows a placeholder "Compass guide is waiting" row; tapping it reopens S1 for the launch. Restricted keeps the chip. Cartoon compass deleted. Focused tests 223/223 pass in Xcode; full suite not run (xcodebuild test blocked by the sandbox PTY). Simulator evidence: `.agent-reports/5.12b.1-prompt/`. Debug build of `f6743b3` installed on the T2 iPhone. Open for Tessa: phone check (motion; VoiceOver on the row and Maybe later), the ghost's look (the real dial's face, ticks and dotted arc, not the handoff's plain ring; arc very faint with the moon down), whether to bundle IBM Plex Mono for PREVIEW (system mono for now), and a full test run in Terminal. Next: 5.12b.2 (row states S2–S6, avatars)._

_Step 5.12a, 2026-10-13 (`docs/LOCATION-SHEET.md`): the compass's Location Off sheet is restyled (system floating sheet, `surfaceRaised`, fitted detent, Young Serif title, path group, primary + new outlined secondary, Close). The secondary now reads "Search for a city instead" (shared title). New DEBUG `-screenState locationOffDialog.*` routes. Before/after screenshots (iPhone 17 + SE 3, default + AX3), interaction checks (Close / outside tap / grabber / search) and VoiceOver order: `.agent-reports/5.12a-location-sheet/`. Focused LocationViewModel*/CompassViewModel* tests 216/216 pass in Xcode; full suite not run. Phone check pending._

_Step 5.10a telescope redraw, 2026-10-12 (`docs/STEP-5.10a-TELESCOPE-REDRAW.md`, Option A): permission-off art replaced with the D2-matched redraw, moon lit left for this illustration only, lens glint kept (DECISIONS.md). 1/3 `6bbdd9a`: five vector layers imported cleanly (no PDF/PNG fallback); spec pivots tube/glint (204, 330), moon (190, 203), star (326, 150); glint is an opacity-only part riding the tube. 2/3 `ef0090b`: spec/motion tests updated plus glint sampling and Reduce Motion still; build-for-testing succeeded; tests not run by the agent (Tessa to run in Terminal). 3/3: screenshots of `locationFailed.denied` (iPhone 18 Pro previews at default/AX1/AX5, SE 3 simulator with `-screenState`) and five fixed-time motion frames in `.agent-reports/5.10a-telescope/`. Art frame, headline and button positions match services off; AX4+ hides the art for every cause, as before; star clears the crescent and tube at max tilt. Phone check pending._

_Step 5.10a.3, 2026-10-12: compass entrance on every reload (LOADER.md §12.11). Root cause of the launch bug: the low-accuracy fade animated each mark's position in a straight line through the centre as the first heading arrived. Now one entrance (`CompassEntrance`) for every sensor start and every place/day change: held out ≤ 0.5 s for the first heading, then in ~10° off and settling over 0.5 s as one piece, readout held until settled; no heading in time → no-heading look, short-way turn on arrival; Reduce Motion fades in aligned. §12.4.1: readout fades out for the lock pill; Now pulse runs until Now is locked; readout 14 pt closer (not half the gap; DECISIONS.md). Build-for-testing succeeded in Xcode; tests not run by the agent (no `xcodebuild test`/simctl): Tessa to run in Terminal. Phone check pending._

_5.5 direction agreed, 2026-10-12: keep rise/set side by side while complete content fits; today's status
and wrapping guidance go below at full width. Stack rise/set only when needed. Include pinned-bar/readout
overlap in review. See DESIGN-1.1.md §4 and DECISIONS.md. Documentation only; implementation and fresh
AX screenshot verification remain pending._

> A living note on where things stand. Update it at the end of each work session
> so the next session (you, or Claude) can pick up cold.

_Release preparation, 2026-10-12: app Debug/Release updated to **0.1 (9)** per the October 8 naming decision. Fresh signed Release archive succeeded and version/signature/release contents were verified: `build/releases/Moonbeam-0.1-build-9.xcarchive`. Release assessment and tester notes: `docs/TESTFLIGHT-BUILD-9.md`. Interim release of completed work; 5.11/5.5/5.12 remain deferred. Upload and App Store Connect acceptance are pending. Tessa’s two earlier October 12 Organizer archives remain 1.0 (8); use the fresh 0.1 (9) archive._

_Step 5.11.3, 2026-10-12: today-only guidance added inside the card beneath the columns. Ordinary messages describe altitude in plain language (no fists); unusual messages use confirmed rise/set context and exact local full/new-moon event days. Other dates retain an empty slot. Guidance works without compass access and does not start location/heading sensors. Build-for-testing passed. Full regression run: 765 tests, one stale pre-altitude expectation failed; corrected that expectation, then guidance/compass/card-height/rise-set focused rerun passed. Default-size iPhone 17 and SE previews reviewed. Large-text accessibility exposes the complete guidance; broader existing AX layout issues remain deferred to 5.5 and a complete scrolled visual review was not obtained. Phone-review follow-up: reduced the guidance reservation to one scaled line to remove the extra blank space beneath short messages; longer messages still wrap. Phone review pending. Evidence: `.agent-reports/5.11.3/`._

_Step 5.11.1, 2026-10-12: today’s moon card now keeps its middle column in all three states: **Up now**, **Not up yet** with a minute-updated countdown, and **Set for today** with the confirmed **“Back late tonight, [time]”** wording. While up, the outside columns show the active pass’s rise and set, including **last night** for a prior-day rise. Other dates retain two columns, and card state continues to use the compass’s existing up/down result. Focused rise/set, midnight, countdown, layout, card-height and compass-tick checks pass: **39 tests, 0 failures**. Default-text simulator review passed without clipping or overlap on iPhone 17 and iPhone SE (3rd generation). Altitude (5.11.2), edge-case voice copy (5.11.3), and broader accessibility reflow (5.5) remain deferred._

_Step 5.11.2, 2026-10-12: today’s **Up now** detail adds the live geometric altitude after the bearing (`266° W · 23° up`). It rounds to whole degrees, displays at least `1° up` whenever the existing rise/set rule says the moon is up, refreshes from the same sampled `MoonPosition` as the compass target, and changes without animation. VoiceOver reads “Moon up now, west, 266 degrees, 23 degrees above the horizon.” The reviewed default-size bearing baseline is preserved; larger text can move altitude beneath the bearing without truncation. Xcode build-for-testing succeeded; focused altitude/service/position/label/layout checks passed **19/19**. iPhone 17 and iPhone SE (3rd generation) reviews passed at default and XXXL text with no card clipping, overlap, or truncation. Edge-case voice copy (5.11.3) and broader accessibility reflow (5.5) remain deferred._

_Phone review, 2026-10-12: Tessa’s phone review (2026-10-12): First ask → Never returned to the telescope; telescope → While Using returned successfully to main with a location; restoring connectivity via Control Center recovered successfully; moon flight/haptic felt successful. Services-off Open Settings reached the app’s Settings page, as designed. Following the chip’s Back → Privacy & Security → Location Services path was not reported; no new routing bug established. Broader onboarding, Restricted and accessibility/device checks remain deferred._

_Simulator review, 2026-10-12: simulator execution authorized. Paired default destinations, iPhone 17 AX3, SE default/AX3, light system appearance and real normal/Reduce Motion recovery recordings reviewed. Found and corrected departing-loader/headline overlap; build-for-testing passed; post-fix simulator suite **757 tests / 59 suites passed in 115.934 s, TEST EXECUTE SUCCEEDED**. No PTY/CoreSimulator errors. Direct blocked entrance timing preserved. Five prioritized phone checks and deferred accessibility/hardware items: `STEP-5.10a-SIMULATOR-REVIEW.md`._

_Where things stand before the simulator-review correction, 2026-10-12: Step 5.10a location consolidation is complete through Chunk 3. Chunk 3 audited the §2 destinations and §3 entry/recovery matrix, confirmed First ask → Never in Settings → foreground automatically opens the telescope, expanded paired destination/search-route coverage, removed the stale saved-city skeleton “Try again” instruction, and reconciled the consolidation/inventory/loader/failure docs. `LocationIssue`'s four cause cases remain intentionally retained. Build-for-testing succeeds; Tessa’s post-Chunk-3 Terminal test run passed (**TEST EXECUTE SUCCEEDED**, 2026-10-12). No new simulator/device capture was attempted in the agent environment. Remaining review is the physical-device checklist in `.agent-reports/latest.md`, including continuous motion and deferred accessibility items._

_Consolidation Chunk 3, 2026-10-12: deterministic coverage now pairs all four launch/main destinations and exercises real search-sheet row dismissal for denied, Services off and authorized No fix (Restricted hides the row), all-cause city search cancel/pick, and First ask returns to each blocked cause. The known First ask → Never return path was already correct and directly covered (`forgetThenNeverIsTelescope`); no tap/fix was required. `MoonCardSkeletonCopy.failedText` now derives the shared No fix headline/body and no longer names Try again. The §2/§3 audit found no other implementation mismatch. Docs now describe the consolidated behavior rather than the historical split. Final build-for-testing passed in Xcode (4.480 s, no errors). Tessa’s post-Chunk-3 full-suite Terminal run reported **TEST EXECUTE SUCCEEDED** on 2026-10-12. Result bundle: `/tmp/mb-dd/Logs/Test/Test-moonbeam-app-2026.10.12_09-17-41--0700.xcresult`. Test count and duration were not supplied. Device/visual reviews remain pending._

_Consolidation Chunk 2c, 2026-10-11 (`docs/STEP-5.10a-CHUNK-2C-OFFLINE-AND-COPY.md`). Item 1 (`13a2453`): "Search for a city instead"; Permission off / Restricted headline "Can’t see your location". Item 2 (`5dead3d`): search actions hide offline with no recents. Uses `NWPathMonitor` behind `ConnectivityService`, watched only while a failure screen or First ask is up. Slots are kept. Known oddity recorded: Restricted offline with no recents has no action. Item 3 (`8f0968b`): both device checks traced and tested; no bug found. 3a needed an active Allow Once. 3b order 1 goes straight to the telescope; order 2 shows First ask then the telescope, as designed. Item 4 (`af392ec`): Services off chip "Back to Settings › Privacy & Security › Location Services". Agent build-for-testing succeeds after each item. Tessa ran the full suite twice in Terminal on 2026-10-12: **754 tests in 59 suites passed**, `TEST SUCCEEDED` (36.440 s; second run 37.632 s). Next: Consolidation Chunk 3._

_Consolidation Chunk 2b, 2026-10-10 (`docs/STEP-5.10a-CHUNK-2B-DEVICE-FIXES.md`). Item 1 (`8a42ae8`): No fix has no button, only Enter a city instead. New body: cellular or Wi-Fi. A return to the app looks again once. Item 2 (`a15d2c7`): a Settings return as not determined goes to First ask. The chip is now "Settings › Moon Signal › Location". Item 2 fix (`9734eaa`): that First ask comes in at once, with no searching label. Item 3 (`aa94da3`) **reverted** (`ad3f292`): the moon screens stay centred. Item 4: crescents lit on the right, with the permission-off star mirrored to (128, 122); renders are in `.agent-reports/5.10a-chunk2b/crescent/`. Tessa ran the full suite in Terminal on `e6d8ed5`: passed (per the 2c step doc), then tested on a device; findings became Chunk 2c. Next: Chunk 2c._

_Consolidation Chunk 2, 2026-10-10: unified destinations. A no-saved-city launch now opens the same illustrated cause screen as an explicit request (First ask keeps the stopped moon). Known blocked states skip searching; a failed search shows the searching moon for `LocationLoader.minimumSearchBeforeMessage` first. First ask's deny / missed recovery / off-in-Settings and the search row over First ask reach the same screens. The Location Off dialog is compass-only. Launch causes now show their Settings chips and restricted's set lines. Tessa's call: Settings return as not determined keeps the guidance at launch too (reversed in 2b item 2: First ask). Search row with no place no longer flashes the empty main screen under the closing sheet. DEBUG `message*` routes show the new launch screens. Agent build-for-testing succeeds; Tessa's full suite passed in Terminal before her 2b device test (per the 2b step doc). No device/visual capture this chunk. LOADER.md §10.3 and the inventory are superseded in places, flagged for Chunk 3 (DECISIONS.md). Next: Chunk 2b._

_Consolidation Chunk 1, 2026-10-10: shared cause definitions. `LocationIssue` (denied / services off / restricted / no fix) and `LocationOffDialog` now take their headline, body, lines, actions and titles from `LocationFailure`. The dialog shows the Settings path as one bold line, and its headline is the cause's. First ask and the dialog's "Search instead" stay separate. Until Chunk 2 there's no path chip under the moon, and restricted's body wraps naturally there. Remaining duplication: `MoonCardSkeleton.failedText` (intentional), onboarding copy, search-sheet strings. Agent build-for-testing succeeds. Tessa ran the focused tests and the full suite in Terminal, outside the agent: 733 tests / 58 suites pass, TEST EXECUTE SUCCEEDED (36.2 s), including the three new tests. 733 vs the 1095/1099 reported by Chunks 5 and 6 is a counting difference, not missing suites: `moonbeam-appTests` (the scheme's only test target) has exactly 733 `@Test` functions in 58 `@Suite`s. Swift Testing's CLI summary counts each parameterized test once, while the earlier Xcode runs counted every argument case (same split as CLAUDE.md's "622 tests / 923 cases"). Expected cases now: 1099 + 8 new = 1107 (not measured). `xcodebuild test` can't open a pseudo-terminal in the agent environment and hangs. Next: Consolidation Chunk 2._

_Location consolidation plan, 2026-10-10: Tessa approved the focused consolidation. `docs/STEP-5.10a-LOCATION-CONSOLIDATION.md` defines the contract and three sequential agent chunks: shared cause definitions; unified destinations with functioning recovery; regression matrix/visual verification. Same cause shares art/copy/actions at launch without saved city and after explicit acquisition. Onboarding/First ask remain separate; onboarding ending and Settings return as not determined stay deferred. Inventory retains the pre-consolidation baseline. Implementation pending; documentation only, no new build/test run. Next: Consolidation Chunk 1._

_Current session, 2026-10-10: 5.10a Chunk 6 complete. Failure searches now leave the old screen in the same turn, hold the existing searching loader for `LocationLoader.minimumSearchBeforeMessage`, crossfade it out over `ContentLoadIn.duration`, then reveal illustration → headline → body → optional path → primary → secondary using the existing stagger/rise. Instant permission/services/restricted failures skip the loader. Reduce Motion keeps the order/fades and drops the rise. Focused motion/wiring tests pass; full suite 1099/1099. Default-size iPhone 17 device evidence is in `.agent-reports/5.10a-chunk6/recordings/`; continuous recording was unavailable because the managed shell could not connect to CoreSimulatorService. Next: stop for review._

_Release preparation, 2026-10-06 (Codex takeover): 5.9.3a is complete at `1b66c3e`; uploaded **TestFlight 1.0 (8)**. Full suite: **648 tests / 970 cases pass**. Signed Release archive succeeds, bundle version verified as 1.0 (8). Assessment and tester notes: `docs/TESTFLIGHT-BUILD-8.md`. Upload succeeded at 9:13 PM PDT; Apple reports the package is processing. Tester notes are ready to paste (App Store Connect browser signed out); loader accessibility review and 5.5 remain deferred._

_Last updated: 2026-10-10 (foreground retry race fixed: the quiet detection retry skips while Use my location is pending; regression test; 1088 pass); 2026-10-10 (5.10a Chunk 4: illustrations as 19 layered vector slices, all SVG, no fallback; on screen identical to the stills; bug found, not fixed: a foreground's quiet detection retry can cancel Use my location, leaving no failure screen (DECISIONS.md); next: Tessa's call on that fix, then Chunk 5); 2026-10-10 (5.10a: launch message link "Enter a city instead", no Use my location row when restricted; Chunk 6 owns 4 items from the recordings (step doc); bug logged, not 5.10a: one-line sentence token tap areas sit ~23 pt high and overlap, the place opened the calendar (DECISIONS.md)); 2026-10-10 (5.10a Chunk 3 recordings for review: 7 videos + README in `.agent-reports/5.10a-chunk3/recordings/` (local, gitignored); DEBUG fixture: services-off/denied grant access on leaving the app, No fix Try again succeeds, new `locationFailed.noFixAgain`; no shipping change; Chunk 4 not started); 2026-10-10 (5.10a Chunk 3, failure screen wired in: shown in place of the main content once the screen is up, recovery via loader → Aha, Location Off dialog dropped for the main Use my location, Enter a city plays the §12 load-in; 1076 cases pass; next: Chunk 4); 2026-10-10 (5.10a Chunk 2b, failure screen at AX sizes: art 96 pt, hidden at AX4+; SE 3 AX2/AX3 still scroll, open); 2026-10-10 (5.10a Chunk 2, failure screen with still art: `LocationFailureView` + `LocationIllustration`, one message block shared with the loader, DEBUG `-screenState locationFailed.<cause>`; not wired in yet; 1056 cases pass; open: First ask, merge scope, SE 3 AX5 fit; next: Chunk 3 wiring); 2026-10-10 (5.10a Chunk 1, location failure model: `LocationFailure` + `LocationViewModel.locationFailure`, failed replacement ends with no skeleton and the token back to "a city"; no UI yet; 1028 cases pass; next: Chunk 2 failure screen; 5.10a.15 WIP still stashed, needs Tessa's call); 2026-10-09 (Build 5.10a.14: `.geometryGroup()` in ContentLoadIn so ViewThatFits children rise with their block; 991 cases pass); 2026-10-09 (Build 5.10a.13: card slot as two layers, card layer loads in with the ordinary replay on every landing, skeleton layer fades out over it in 0.2 s; RisingIn removed; 991 cases pass); 2026-10-09 (Build 5.10a.12: card fade 0.25 s ease-out and 24 pt rise 0.55 s ease-in-out on separate curves, so the card is seen travelling; 991 cases pass); 2026-10-09 (Build 5.10a.11: skeleton exits in 0.1 s with no delay, gone before the card moves; card rise 24 pt; 991 cases pass); 2026-10-09 (Build 5.10a.10: real card rises in as one unit via state-driven `RisingIn` (fade + 16 pt, 0.45 s), not a transition; 991 cases pass); 2026-10-09 (Build 5.10a.9: real card above the skeleton, rises 16 pt over 0.45 s (+0.1 s); skeleton exits in 0.25 s; 991 cases pass); 2026-10-09 (Build 5.10a.8: old card, city line and skeleton swap in one frame (ambient fades off and transaction animation cleared while replacing); old-card ink check added to PlaceChangeLayoutTests, proven to fail without the fix; 990 cases pass); 2026-10-09 (Builds 5.10a.6 + 5.10a.7: cross-fade-only city line, shorter replay 0.4 s / +0.1 / +0.25, whole card rises in; old card and city line gone in one frame; skeleton at once, 400 ms threshold removed, 350 ms minimum kept; 990 cases pass; flags in `.agent-reports/5.10a.6-7/findings.md`); 2026-10-09 (Build 5.10a.5: old card gone at once, city line hides at once and reveals once, card content rises into the skeleton's frame; 990 cases pass; flags in `.agent-reports/5.10a.5/findings.md`); 2026-10-09 (Build 5.10a.4: place change lands slower and in order, city line 0.8 s → card +0.25 s → compass +0.6 s, 0.7 s each; 990 cases pass; flags in `.agent-reports/5.10a.4/findings.md`); 2026-10-09 (Build 5.10a.3: city line hidden during My location, fades in 0.5 s; shimmer skeleton without text, 0.5 s cross-fade; 989 cases pass; flags in `.agent-reports/5.10a.3/findings.md`; the compass entrance needs a new number); 2026-10-09 (Build 5.10a.2b: sentence stays and keeps its date, only the city cross-fades; card + compass replay only; slot held; skeleton ≥ 350 ms; 988 cases pass; next: Tessa's device check, then 5.10a.3); 2026-10-09 (place change after 5.10a.2 checked on device: sentence blanks and replays, shows "today", content jumps, skeleton flashes; specced as 5.10a.2b (LOADER.md §12.9); ‹ › tap response specced as 5.10c (COMPASS-1.1.md §9.20: scale 0.88, lighter fill, held ≥ 90 ms, soft haptic per step); 5.10b confirmed on device; Day arrows still float after 5.10, on certain dates only (Oct 19 / Oct 26 / Oct 28 / Nov 11); Roadmap item 2 reopened as 5.10b: reproduce first, then fix + frame-sampling test (COMPASS-1.1.md §9.19, DECISIONS.md 2026-10-09); landing haptic OK on device; next: 5.10b prompt); 2026-10-08 (Cowork planning session after build 8 testing: Roadmap section added (work top to bottom); 5.10a specced (LOADER.md §12: one replayable load-in, place change, card skeleton, compass entrance + polish); 5.11 specced (new MOON-STATE.md); version naming 0.1 (9) from build 9, design rounds D1.x; build 8 testing notes routed in DESIGN-REVIEW.md; next: Roadmap 1 housekeeping, then 5.10); 2026-10-06 (Build 5.9.3b.6: 150 ms load-in stagger everywhere, after Aha 0.30 / 0.45 / 0.60 s; soft haptic as the moon lands; 969 cases pass; next: Tessa's check (feel the haptic), then 5.9.3a); 2026-10-06 (Build 5.9.3b.5: Aha leaves at the flight start; after a recovery the screen loads in by block around the flight, compass last; 968 cases pass; next: Tessa's check, then 5.9.3a); 2026-10-06 (Build 5.9.3b.4: flight overlaps the landing by 0.25 s on a curve that moves at once; 967 cases pass; next: Tessa's check, then 5.9.3a); 2026-10-06 (Build 5.9.3b.3: no pause after the landing, flight starts at the landing, Aha fades during the flight; 961 cases pass; next: Tessa's check, then 5.9.3a); 2026-10-06 (Build 5.9.3b.2: recovery is moon first: the ride starts at the fix at the cycle's speed, Aha 1 s before landing, 0.6 s rest; 959 cases pass; next: Tessa's check, then 5.9.3a); 2026-10-06 (Build 5.9.3b: label leaves at the fix (~3 ms), Aha overlaps at 0.15 s, moon rides forward to the real phase with a first-install lap; onboarding moon has the earthshine dark side (§11.6 item 5); 948 cases pass; next: Tessa's check, then 5.9.3a); 2026-10-06 (Build 5.9.3c moon smoothness: handoff month timing + sine ease, earthshine disc, glow follows k, eased stop; 928 cases pass; next: Tessa's check, then 5.9.3b); 2026-10-06 (Step 5.9.3 loader polish specced: LOADER.md §11, `design/1.5-loader-polish/MoonLoader.swift`; build order 5.9.3c → b → a; the agent's 5.9.3a stop was the missing spec); 2026-10-06 (5.9.2 flow pass: A/B/C built, Forget saved place, 923 cases, on the T2 iPhone); 2026-10-06 (5.9.2 default-size flow pass, part 1: Aha now waits for a full moon (was in over a dark moon); 919 cases pass; two timing calls open for Tessa, `.agent-reports/5.9.2/main-flows/findings.md`); 2026-10-05 (Location Services switch read off the main actor, loader clock starts before the permission read (LOADER.md §9 follow-up); device probe: authorized launches ready at 250–430 ms; 862 cases pass; Tessa's location-flow handoff recorded as LOADER.md §10, not built yet; next: build §10); 2026-10-05 (Build 5.9.1: launch stall fixed at its likely cause (not reproduced on device), 4.8 retry no longer cancels the launch fetch, content loads in, loader starts at a crescent; 562 tests / 857 cases pass; next: Tessa's device check, then 5.5); 2026-10-05 (Build 5.9: launch loader, the phase-cycle moon past 400 ms; 552 tests / 843 cases pass; next: Tessa's device check, then 5.5); 2026-10-03 (TestFlight 1.0 (6) and 1.0 (7) uploaded, same build twice; `CURRENT_PROJECT_VERSION` 7, next upload 8); 2026-10-03 (TestFlight build 5 prepared, 1.0 (5): Compass 1.1 spike + 5.6; Release build checked; 823 cases pass; archive/upload are Tessa's); 2026-10-03 (Build 5.6 [spike]: pinned compass bar, never shows at the default size, shows at xxxLarge / AX; all 823 cases pass; next: device check, then 5.9, then 5.5); 2026-10-03 (Build 5.4.8 [spike]: "After midnight" 13 pt, one line, no-rise card no longer grows; all 812 cases pass in Xcode); 2026-10-03 (Order: 5.4.8 + 5.6 in one run, then 5.9, then 5.5 AX reflow last); 2026-10-03 (Build 5.4.7 [spike]: Up now between Moonrise and Moonset, card 46 pt shorter; all 809 cases pass in Xcode; next: Tessa's device check of 5.4.6 / 5.4.7, then 5.6); 2026-10-03 (Build 5.4.6c [spike]: bottom bar, §9.12 fixes; all 797 cases pass in Xcode; next: Tessa's device check, then 5.6); 2026-10-02 (Build 5.4.6b [spike]: dial 260 pt, gaps, "After midnight"; next 5.4.6c; Build 5.4.6a [spike]: compact card; Compass 1.1 spike built, 5.4.1–5.4.5; sensors start when any part of the compass shows; next: the pinned-bar rule, then 5.5); 2026-10-01 (TestFlight build 4 prepared; onboarding Settings fix; Show onboarding in TestFlight; tap animation and DEBUG onboarding trigger built; next 5.5; Moon Signal app icon in; 5.8 moon arc built; next: DEBUG onboarding trigger, tap animation, then 5.5; TestFlight build 3 uploaded with 5.7; moon arc decided (option B, 5.8); Step 5.7 onboarding built ahead of 5.5/5.6; Step 5.3 madlib sentence built, with §3.1a; 5.2 follow-ups; Step 5.2 moon card built; 5.1 theme; Design 1.1 settled: DESIGN-1.1.md, Step 5; 4.14, Step 2.2 and 4.15 built; device checks pending)_

_Build 5.10a.2 completed 2026-10-09 (continued from Codex's uncommitted work): card skeleton after 400 ms during Use my location, sized by the replaced card; failure copy in the skeleton (also on a refused prompt / Location Off); VoiceOver focus to the card on landing; 6 new tests, all 982 cases pass. Not yet seen on screen. Next: Tessa's device check, then 5.10a.3. Report: `.agent-reports/5.10a/5.10a.2-findings.md`._

_Build 5.10c completed 2026-10-09: ‹ › use 0.88 scale, 10% white fill, ≥ 90 ms hold, 0.15 s spring release, and a soft 0.5 haptic per enabled step; extended frame sampling and all 974 cases pass. Report: `.agent-reports/5.10c/`._

_Build 5.10b completed 2026-10-09: reproduced first; exact madlib line slot fixes the cause; the 0.5 s frame-sampling regression and all 973 cases pass. Report: `.agent-reports/5.10b/`._

_5.11.1 phone-review follow-up, 2026-10-12: middle-column detail now aligns to the top of its reserved text slot, and the title shares its reserved title baseline. Removes the extra Up now/bearing gap seen on the phone while retaining space for longer down-state copy. Build-for-testing passed; existing MoonCardHeightTests and RiseSetLayoutTests passed. Phone visual confirmation remains pending._

## Where things live
- **Local repo:** `~/app-ideas/moonbeam` (the one true folder)
- **GitHub:** https://github.com/tessa101/moonbeam_app (`main`)
- **Xcode project:** `moonbeam-app/moonbeam-app.xcodeproj` (app target + `moonbeam-appTests`)
- The `moonbeam-app` scheme is shared and version-controlled; `xcodebuild test` depends on it
- Don't tick "Create Git repository" in Xcode. This folder already has one.

## Done
- Planning docs: PRODUCT, ARCHITECTURE, ASTRONOMY, DECISIONS, CLAUDE.md
- Xcode project created inside the repo, plus a `.gitignore`
- Astronomy Engine sanity check (JS, Mar Vista, 2026-09-23): rise 5:18 PM 105° ESE · set 3:37 AM 252° WSW · 91% illuminated
  (that 91% was sampled at local noon; the agreed convention now puts the reference at 94% — see §5)
- Astronomy Engine spike: vendored v2.1.19 + bridging header, app builds and prints the moon table.
  Rise/set **reproduce the JS values exactly** (5:18 PM 105° ESE · 3:37 AM 252° WSW).
- Toolchain settled: Swift 6 language mode, complete strict concurrency, iOS 26.0 minimum. No source
  changes were needed to satisfy strict concurrency.
- **Location, step 2 — service layer (2026-09-25).** LOCATION.md §6 built and §7's service tests
  written: `Place` (now Codable/Hashable with displayName/shortName/time-zone predicate),
  `PlaceSuggestion`, `LocationAuthState`, `LocationService` + `CoreLocationService` + fake,
  `PlaceSearchService` + `MapKitPlaceSearchService` + fake, `PlaceStore` +
  `UserDefaultsPlaceStore` + in-memory fake, and the shared `MKMapItem` → `Place` mapping. Uses the
  iOS 26 APIs: `MKReverseGeocodingRequest` and `CLLocationUpdate.liveUpdates()`, not `CLGeocoder`.
  Info.plist carries `NSLocationWhenInUseUsageDescription` and
  `NSLocationDefaultAccuracyReduced` (both verified in the built app). Builds clean, no warnings.
  Six API/spec deviations are logged in DECISIONS.md 2026-09-25 and folded back into LOCATION.md.
  **No UI yet** — the view model, screen and dialog are the next slice.
- **Location, step 2 — view model + screen (2026-09-25).** `LocationViewModel` (§3 launch logic,
  §4 permission branches, and the 10 s timeout, which *cancels* the fix when it fires),
  `LocationScreen` (plain, unstyled) and `LocationOffDialog` (denied / services-off / restricted),
  plus `AppInfo.name` as the single app-name constant. The app now opens on the location screen,
  and picking a place loads the existing spike moon table (`ContentView`) for it. Review fixes from
  the service-layer commit: a current location is never named after `mapItem.name` (a street
  address). The mapping uses `cityName`, then `cityWithContext`'s first component, then fails. The
  unreachable "Mar Vista, Los Angeles" display-name test was dropped. **87 tests / 171 cases,
  8 suites, all passing** in Xcode's runner. Builds with no warnings. Decisions are in
  DECISIONS.md 2026-09-25 ("Location view model, screen and dialog").
- **Location, Step 2.1 — search sheet with recent cities (2026-09-26).** Spec:
  [SEARCH-RECENTS.md](SEARCH-RECENTS.md), which amends LOCATION.md. Built in the §8 build order:
  - `PlaceStore` recents (cap 8, dedupe via `Place.isSameCity(as:)`, move to front, remove), with a
    new `recentPlaces` key seeded once from `lastViewed`
  - `SearchSheetViewModel`: recents at 0 characters, filtered recents at 1, type-ahead from 2
  - `SearchSheet`, and the main-screen field turned into a button that opens it
  - Decisions A–C: the location row closes the sheet first; the row is hidden when viewing the
    detected location; the "Back to {City}" chip is removed
  - **129 tests / 217 cases across 10 suites, all passing** in Xcode's runner, with no build
    warnings. Sheet auto-focus was checked in the iPhone 17 simulator (keyboard comes up on open)
    and on device by Tessa (field focused on open). Decisions are in DECISIONS.md 2026-09-26.
  - **Device QA pending** (see Next, item 5).
- **Step 3 — date selection (2026-09-26).** Spec: [DATE.md](DATE.md), plan and as-built notes in §10.
  Commits 2e64a8d → 52e3281, plus the docs.
  - `DaySelection` (`.today` / picked day, calendar-day math in the place's zone, noon anchor, ±366)
  - `DayLabelFormatter` ("Today · Sat, Sep 26, 2026" and the spoken form)
  - `FakeMoonService`
  - Day selection in `LocationViewModel`, rolling over on foreground only
  - The time zone label sampled at local noon on the selected day
  - `DateControl` and `CalendarSheet`
  - The spike table is built for the selected day (`today:` → `day:`). After the review it no longer
    repeats the city or date, which the search field and date control already show
  - Decisions 1–4 are in DECISIONS.md 2026-09-26, including the calendar wheel draft and Done
  - Review follow-ups (07478c7 → b4e5b8e, plus the docs):
    - shorter date label ("Sun, Sep 27"; year only in another year)
    - 44 pt tap target for the Today chip
    - date field fills the row; location button above the date control
    - Today chip removed from the date row; back to today is the calendar sheet's Today button,
      disabled on today
    - no duplicate city/date in the table
  - **179 tests / 273 cases across 14 suites, all passing** in Xcode's runner on the iPhone 17
    simulator. No build warnings.
  - Checked in the iPhone 17 simulator:
    - ‹ / › update the label and table
    - the sheet fits at medium for a five-row month
    - the wheel keeps the sheet open, and Done appears
    - a day tap picks the day and closes the sheet
    - Oct 3 in Westminster shows "No moonrise today"
  - **Device QA pending** (see Next, item 6).
- **Step 4 — compass, in progress (2026-09-28).** Spec: [COMPASS.md](COMPASS.md).
  - 4.1 `MoonPosition` + `MoonService.moonPosition(for:at:)` (moon-up = latest rise after latest set)
  - Display name and `AppInfo.name` → "Moon Signal"
  - 4.2 `HeadingService` + `CoreLocationHeadingService` + fake; `HeadingReading` (low accuracy > 15°)
  - Portrait lock and iPhone-only
  - 4.3a `CompassViewModel`: §2 visibility, targets, lock/hold/release, 30 s Moon refresh, sensor lifecycle
  - 4.3b `LocationViewModel` owns and feeds the compass (detected place, permission, selected day's `MoonDay`)
  - Moon table uses the shared bearing formatter (359.6° reads "0° N" in both)
  - 4.4 `CompassView` + `CompassDial` (plain) under the moon table; placeholder hint and low-accuracy
    text; VoiceOver labels from the view model. `LocationScreen` reports on-screen via
    `onScrollVisibilityChange`/`onDisappear` and forwards `.background`.
  - Checked in previews (locked, low accuracy, no compass, location off; AX 3 in dark mode). The app
    launches in the iPhone 17 simulator with no errors. The live compass needs a device.
  - Follow-ups from the first device test (2026-09-29), one commit each:
    - 4.5 haptic tap on lock acquire
    - 4.6 proximity states (Here / Nearby ≤ 60 mi / Far); Turn On Location from the compass hint
      keeps the searched city, including after Settings
    - 4.7 target rows removed; the dial reads its targets to VoiceOver
  - **322 tests / 462 cases across 21 suites, all passing** in Xcode's runner on the iPhone 17 simulator.
  - **Device QA pending** (see Next, item 7).

## Roadmap (Tessa + Cowork, 2026-10-08) — work top to bottom
Rule: finish what changes the card before the AX reflow, or the reflow is done twice.
1. [ ] **Housekeeping:** push `5122505`; commit MOON-STATE.md + the 2026-10-08 doc changes; paste tester notes
   (TESTFLIGHT-BUILD-8.md "What to Test") into App Store Connect.
2. [ ] **5.10 quick fixes** (one commit each):
   - [x] ‹ › day arrows float above the card when stepping days (fixed in 5.10b, **confirmed on device by Tessa 2026-10-09**: exact madlib line slot + both arrows sampled during the 0.5 s transition on all four dates, both directions, plus spread dates; §9.19–9.20). Then the ‹ › tap response
   - [x] **5.10c** (confirmed on device by Tessa 2026-10-09) ‹ › tap response: 0.88 scale, lighter fill held ≥ 90 ms, soft 0.5 haptic per enabled step; extended frame sampling; 974 cases pass (COMPASS-1.1.md §9.20)
   - [x] Landing haptic audited (2026-10-08; Tessa: OK on device 2026-10-08): implementation matches LOADER.md §11.2.7 and stays distinct from
     COMPASS.md §4.5's firm lock tap; recovery flight only, as designed. No clear bug/code change.
3. [ ] **5.10a place change + one load-in** (LOADER.md §12): 5.10a.1 replayable load-in, old place out → 5.10a.2 card
   skeleton → 5.10a.3 compass entrance + readout fade + Now pulse (§12.4, §12.4.1). Date changes cross-fade in place.
   - [x] **5.10a.1:** replayable `ContentLoadIn`; old place removed and token changed before sheet dismissal.
   - [x] **5.10a.2:** card skeleton past 400 ms, failure in its frame, no compass until the card lands (§12.8);
     device check pending.
   - [x] **5.10a.2b** (built 2026-10-09, 988 cases pass; device check pending; LOADER.md §12.10): device-check fixes from Tessa's 2026-10-09 video: the sentence stays and keeps its date (only the city cross-fades), hold the card slot, skeleton shown ≥ 350 ms (LOADER.md §12.9, DECISIONS.md 2026-10-09)
   - [ ] **5.10a.3:** compass entrance + readout fade + Now pulse (§12.4, §12.4.1). **Next up.** Widened 2026-10-12: the entrance runs on every compass reload, not only a city change (city change confirmed fixed on phone; launch still shows north-up fade-in, centre collapse, late spin). Spec: `docs/STEP-5.10a.3-COMPASS-ENTRANCE.md`; evidence video `.agent-reports/5.10a.3/compass_on_launch_bug.mov`.
   - [x] **5.10a location-failure Chunk 6** (built 2026-10-10, 1099 cases pass): loader → failure crossfade, ordered `ContentLoadIn` entrance, 1.2 s shared search minimum, instant-failure path, Reduce Motion zero-rise; Chunk 3 flash/overlap findings resolved. Continuous simulator recording unavailable; representative device captures retained locally.
4. [x] **5.11 moon state** (MOON-STATE.md; 5.11.1/.2 `810bc6e`/`75cba2c`, 5.11.3 `be6bbeb`, Tessa approved 2026-10-12): 5.11.1 middle column on today (Up now / Not up yet / Set for today),
   countdown, this pass's rise while up → 5.11.2 `23° up` → 5.11.3 edge-case voice line (draft copy).
5. [~] **5.5 AX reflow** incl. the always-three-column card on today and the SE 3 connector; loader VoiceOver /
   Reduce Motion review (LOADER.md §10.6).
6a. [~] **5.12b location off, prompt + moon guide** (5.12b.1/.1a/.1b, 5.12b.2 and 5.12b.3a done 2026-10-13; 5.12b.3b 2026-10-14) (Tessa, 2026-10-13; `docs/LOCATION-OFF-FLOW.md`): ghosted compass prompt, new subhead, Maybe later, dismissed row (S2–S6), swap polish. Replaces the 5.12 cartoon compass. Three small runs: 5.12b.1 → .2 → .3.
6b. [ ] **5.13 search is a detour, "That's okay for now", sheet content, tap feedback** (Tessa, 2026-10-14/15;
   `docs/STEP-5.13-ONBOARDING-DECLINE-SEARCH.md`): Cancel returns to where search was opened; Got it opens search;
   Use my location first with the pin, five suggested cities with no recents; every control shows a pressed state on
   a normal tap. Three small runs: 5.13.1 → .2 → .3. Not built. **5.13.1/.2 on hold** until the cancel-search flow is
   decided (MVP blocker, separate chat); .3 parts 1-2 done 2026-10-15 (`98f1d93`, `7b03608`), part 2b + 3 done 2026-10-15 (`7090bc0` + drift test).
6c. [~] **5.14 cat on the landing + onboarding load-ins** (`docs/STEP-5.14-ONBOARDING-CAT-AND-LOAD-IN.md`): cat motion
   is closed; 5.14.2 is implemented in the current uncommitted worktree. The declined screen now uses indexed
   `ContentLoadIn`, the shared 0.2 s outgoing fade and delayed ScreenChanged. Root onboarding/main handovers wait for
   the exit fade; no-city actions load/fade with established tokens. Focused transition/recovery checks 19/19 and
   build-for-testing pass. iPhone 17 simulator flow review passed without clipping; the specified sequential
   exit/entrance has a brief background-only beat. Physical-device motion feel, Reduce Motion, VoiceOver and Settings
   recovery remain. Debug onboarding replay now clears stale displayed/lookup state without deleting the saved place
   or recents, blocks saved-city restoration and authorized stand-ins while noCity, and permits only an explicit
   LocationAllowed outcome to enter the GPS loader/Aha path. Replay/returning-user regressions pass in two focused
   selections (41/41 and 85/85); build-for-testing passes.
   Follow-up visual fixes: the searching halo now completes its transparent falloff inside its canvas at maximum
   breath, and the shared background continues through the status-bar safe area with no opaque app-owned backing.
   iPhone 17 and SE 3 simulator landing/upsell checks passed; illustration/layout selection 156/156.
   Separately, date arrows now update compass markers without replaying the entrance settle; fixed-heading repeated
   off-today/back coverage plus existing genuine-entrance coverage passes 51/51.
6d. [ ] **App Store prep checklist** (2026-10-15, `docs/APP-STORE-PREP.md`): proposed cut line A, ordered work, store
   assets, open decisions. Draft; cut line not yet confirmed by Tessa.
6. [x] **5.12 location off:** the cartoon-compass teaser (option 1b, 2026-10-12) is superseded by 5.12b and removed in 5.12b.1. Still open from it: confirming that restricted keeps the chip (carried into 5.12b). See DECISIONS 2026-10-12 "5.12 location-off teaser" and 2026-10-13 "5.12b".
7. [~] **TestFlight 0.1 (10) prepared** (2026-10-14, `c205672`; `docs/TESTFLIGHT-BUILD-10.md`): `CURRENT_PROJECT_VERSION`
   9 → 10, `MARKETING_VERSION` stays 0.1. 1287/1287 pass; Release build succeeds (one new warning, see the doc).
   Archive + upload are Tessa's. Ships: 5.11, 5.10a.3, 5.12a, 5.12b, debug tools panel, telescope redraw (phone check
   pending; correction not in), and:
   - [x] **Dynamic compass sizing** (`45c2717`, confirmed on device): the dial fits the screen height.
   - [x] **Compass simplification** (closed, confirmed on device): 5° minor ticks only; mid ticks, numbers and
     crosshair stay.
   - [x] **Telescope redraw:** removed from the plan (Tessa, 2026-10-16); the permission-off telescope is replaced by
     the ready-to-look cat (5.14). `docs/STEP-5.10a-TELESCOPE-REDRAW.md` is superseded.
   - [ ] **A11y / 5.5 reflow:** not in build 10 (item 5).
   Before: 0.1 (9) (archive built and verified 2026-10-12, `d9eba76`; upload pending). If App Store Connect rejects
   0.1, go back to 1.0 (DECISIONS.md 2026-10-08, version naming). Then device QA at default / AX1 / AX5; check the
   5.8 arc after midnight (draws from the evening's rise; rise/set dots on the arc ends).
8. [ ] **Design review + pre-1.0:** motion pass, voice A (always-on answer line), light mode, onboarding copy, Round 2
   screens, VoiceOver order at AX2, final name + persona; remove Show onboarding / Forget saved place / `BuildChannel`;
   replace `appStoreReceiptURL`; USNO rows (item 3 below).
8a. [ ] **Design track (Tessa, 2026-10-12, not agent work until designed):** redo the location-settings bottom sheets (layout hard to parse); telescope illustration: redraw dropped 2026-10-16, replaced by the ready-to-look cat (5.14); 5.12 exploration.
9. Later: Daily Moon Report widget / push; sun / tide sister app.
- OK for now: sentence tokens have no pressed state.

## Next
0. [ ] **Step 5.9.3 loader polish** (LOADER.md §11, DECISIONS.md 2026-10-06), one small prompt each: **5.9.3c** moon smoothness (built 2026-10-06) → **5.9.3b** transitions + phase ride (built 2026-10-06) → **5.9.3b.2** recovery moon first (built 2026-10-06) → **5.9.3b.3** no pause after landing (built 2026-10-06) → **5.9.3b.4** flight overlaps the landing (built 2026-10-06) → **5.9.3b.5** Aha out earlier, screen by block (built 2026-10-06) → **5.9.3b.6** 150 ms stagger + landing haptic (built 2026-10-06) → **5.9.3a** line height / text width (built 2026-10-06, `1b66c3e`). Then Tessa's device check.
1. [x] Push to GitHub (docs + Xcode project are on `main`)
2. [x] Astronomy Engine spike: vendor `astronomy.c/.h`, bridging header, print the moon table for a hardcoded city
3. [x] Add a test target and pull USNO reference values
   - `moonbeam-appTests` (Swift Testing, app-hosted, shared scheme): **22 tests / 91 cases, all
     passing.** MoonPhase angle→name incl. wraparound, CompassFormatter sector edges, and
     AstronomyEngineMoonService against the §5 Mar Vista row.
   - Since the location work (2026-09-25) the target holds **87 tests / 171 cases across 8 suites**,
     all passing in Xcode's runner.
   - **Validated against USNO:** rise and set times within ±2 min (engine 17:18:30 / 03:37:09 vs
     USNO 17:19 / 03:37), illumination at local noon within ±1% (90.9% vs USNO's 91%), and phase
     name. Azimuths have no USNO equivalent — USNO publishes none, which is why we calculate on
     device — so those stay engine-derived regression guards, labelled as such in the tests.
   - Note the moment mismatch in §3: USNO samples `fracillum` at local noon, the app displays
     tonight's local midnight (94%). Both are asserted, separately and for different reasons.
   - [ ] **Confirm `xcodebuild test` on the Mac.** The 91 passing cases ran in Xcode's own runner; the
     agent's sandbox couldn't launch the simulator from the command line. Run the command in CLAUDE.md
     from Terminal and expect `** TEST SUCCEEDED **`.
   - [ ] **Fill the remaining ASTRONOMY.md §5 rows from USNO** (engine predictions shown, ±2 min expected):
     | Row | Date | Coords, tz | Engine predicts | USNO query |
     |---|---|---|---|---|
     | Reykjavík (high latitude) | 2026-09-23 | 64.15, -21.94 · UTC, no DST | rise 19:07 · set 02:01 | `oneday?date=2026-09-23&coords=64.15,-21.94&tz=0&dst=false` |
     | Sydney (southern hemisphere) | 2026-09-23 | -33.87, 151.21 · AEST, no DST yet | rise 14:24 · set 03:41 | `oneday?date=2026-09-23&coords=-33.87,151.21&tz=10&dst=false` |
     | Mar Vista (no moonrise) | 2026-10-03 | 34.00, -118.43 · PDT | **no rise** · set 14:27 (rise 23:12 on 10/2, 00:22 on 10/4) | `oneday?date=2026-10-03&coords=34.00,-118.43&tz=-8&dst=true` |

     Base URL: `https://aa.usno.navy.mil/api/rstt/`. Open from the Mac (the cloud sandbox is blocked).
4. [ ] Build the SwiftUI table → **now part of Step 5 (Design 1.1), item 5.2**
   - Design settled 2026-09-30: [DESIGN-1.1.md](DESIGN-1.1.md) §3.2 (moon card, incl. "No moonrise today").
   - **Step 5 build order** (DESIGN-1.1.md §7, one commit each): 5.1 theme · 5.2 moon card · 5.3 madlib
     sentence · 5.4 compass restyle · 5.5 AX reflow · 5.6 pinned compass bar · 5.7 onboarding · then
     device QA at default / AX1 / AX5.
   - [x] **5.1 theme (2026-09-30):** `Theme/Theme.swift` (color tokens, type scale, bundled font names),
     `Theme/ScreenBackground.swift` (`bg` + top amber glow), fonts in `Resources/Fonts` + `UIAppFonts`,
     forced dark (`UIUserInterfaceStyle`), `AccentColor` = `accent`; the former iOS 26 solid status-bar
     backing was removed by Tessa's 2026-10-16 design revision. App root defaults to the body font and `textPrimary`. `ThemeTests`: fonts register, §2
     contrast table holds.
   - [x] **5.2 moon card (2026-09-30):** `Features/MoonTable/` (`MoonCard`, `MoonTableViewModel`,
     `PhaseGlyph` + `PhaseGlyphGeometry`), `Formatting/MoonTableFormatter`. Header "Today · Wed, Sep 30"
     with ‹ › (moved out of `DateControl`, which now only opens the calendar until 5.3), phase glyph
     with a real terminator, rise/set columns with the place's zone beside each time (replaces the
     "Sydney · AEST" line). Spike `ContentView` / `SpikeMoonTableViewModel` deleted. 371 tests / 568
     cases pass. Screenshots: `.agent-reports/design-1.1/`. **Open for Tessa:** the zone wraps under the
     time at default size (DECISIONS.md "5.2 moon card"). **For 5.4:** `tick` → `#807075`
     (DESIGN-1.1.md §2, §7). Next: 5.3 madlib sentence.
   - [x] **5.2 follow-ups (2026-09-30):** rise/set times round to the nearest minute (were truncated: LA
     9:09 / 2:26 → 9:10 / 2:27, matching USNO); rise/set VoiceOver labels end with the degrees
     ("east-northeast, 58 degrees"). Zone wrapping under the time accepted (Tessa).
   - [x] **5.3 madlib sentence (2026-10-01), with §3.1a:** "Where can I find the moon / 📅 tonight in /
     📍 Los Angeles, CA?" on three fixed lines (a long city shrinks to 0.8 before wrapping; the card doesn't
     move). Tokens open the calendar and search sheets; VoiceOver reads the sentence, then "Date, tonight,
     button", "Place, Los Angeles, C A, button". No place: "a city" token + Use my location (secondary
     button). Custom `token.calendar` / `token.pin` symbols from the HTML. `DateControl` and the search-field
     button are gone. `MadlibFormatter`, `MadlibSentence`, `SecondaryButtonStyle`. 388 tests / 594 cases.
     Screenshots: `.agent-reports/design-1.1/5.3-*`. **Time zone check (Tessa's report):** the zone still
     shows beside/under the times for Sydney (GMT+10), London (GMT+1) and Sydney River (ADT) in the
     simulator; places in the phone's own zone show none, by design (§11 Q3). **Found, not fixed:** the
     recent "Sydney, Australia" resolved to Sydney River, Nova Scotia (search resolve, Step 2.2). Next: 5.4
     compass restyle.
   - [x] **5.3 sentence revision (2026-10-01, Tessa):** "Where will the moon / be 📅 [date] / in 📍 [city]?".
     At the default size only, the three lines shrink together (minimum 0.7×) before any wraps; other sizes
     don't shrink and wrap. 401 tests / 613 cases. Screenshots: `.agent-reports/5.3-sentence-breaks/`.
     **Check on device:** Irvine, Rancho Santa Margarita and a 2027 date at default and AX3.
   - [x] **5.2 follow-up, smaller AM/PM (2026-10-01):** the day period is Young Serif at 60% of the time, same
     colour, on the baseline, found by the `.amPM` date field (works where it comes first or isn't used).
     At AX3 it wraps under the digits. One deprecation warning, on purpose (DECISIONS.md). 404 tests / 619 cases.
     Screenshots: `.agent-reports/5.2-ampm/`.
   - [x] **5.4 follow-up, live Moon marker (2026-10-01):** the Moon is a ~20 pt phase glyph (the card's), not a
     dot; locked like the others; VoiceOver "Moon now, west, 275 degrees". 403 tests / 615 cases. Screenshots:
     `.agent-reports/5.4-moon-marker/`. **Check on device:** with the moon up, the marker reads as the moon,
     not a second moonrise.
   - [x] **5.4 compass restyle (2026-10-01):** heading readout (Young Serif 24 in a 40 pt slot), 220 pt
     dial (gradient face, 15° tick dots, upright N/E/S/W with N amber, ↑/↓ by the rise/set dots, 18 pt
     live Moon dot with no arrow), lock = amber pill + dot ring/glow + dial halo, notes as amber-tint
     pills (`CompassNote`) with Use Precise Location / Turn On Location as secondary buttons. `tick` →
     `#807075`. Behavior unchanged (haptic, sensors, Far hides the dial); Reduce Motion swaps with no
     animation. 398 tests / 604 cases. Screenshots: `.agent-reports/5.4-compass/`. **Check on device:**
     the lock pill + haptic, marks moving smoothly, notes in low accuracy. Next: 5.5 AX reflow (incl. the
     260 pt dial).
   - **Order change (Tessa, 2026-10-01):** 5.7 onboarding is built first; **5.5 AX reflow and 5.6 pinned compass
     bar are deferred until after 5.7.**
   - [x] **5.7 onboarding (2026-10-01):** Landing → Location upsell → iOS prompt → "That’s okay" (after Don't
     Allow only); the prompt only from the Use my location tap. Allow / Allow Once → main screen, normal launch;
     Got it → "a city" empty state; Enable location → app Settings, and back authorized → main screen; Search
     instead → main screen with the search sheet, no prompt. Shows only with no saved place, permission not
     determined and onboarding not completed (any exit sets the flag). DEBUG reset: launch argument
     `-resetOnboarding`. Placeholder copy from the mockup, as-is (DECISIONS.md "5.7 onboarding"). 427 tests / 648
     cases. Screenshots: `.agent-reports/5.7-onboarding/` (default + AX5). **Check on device:** fresh install →
     onboarding; Allow Once; Don't Allow → Enable location → turn on in Settings → back lands on the main screen.
     **Next, in order (2026-10-01):** (1) DEBUG onboarding trigger: `-forceOnboarding` (ignores all
     conditions) + `-onboardingPage landing|upsell|declined`, no stored-state changes, temporary; (2) tap
     animation on buttons (DECISIONS.md 2026-10-01); (3) **5.8 moon arc** (DESIGN-1.1.md §3.3a, option B, 24 pt glyph, dial 196 pt); (4) 5.5 AX reflow, then 5.6 pinned bar.
     **Open:** lock halo vs the amber arc; pinned bar's compact dial (decide in 5.6).
   - [x] **5.8 moon arc (2026-10-01, built ahead of the DEBUG trigger and tap animation at Tessa's request):**
     dial 196 pt; the moon's pass as an arc outside the rim (option B: travelled hairline, dotted rest), rise/set
     dots on it, the live Moon a 24 pt glyph on a `bg` disc, heading capsule beyond the arc. Moon down / other
     days: the pass from that day's moonrise, dimmed, no glyph. Path sampled every 15 min by the new
     `MoonService.moonPass(for:containing:)` (`MoonPass` model), so southern-hemisphere passes run through the
     north. VoiceOver unchanged. 448 tests / 669 cases. Screenshots: `.agent-reports/5.8-moon-arc/`.
     **Check on device:** the arc follows the moon over an evening; the block is ~47 pt taller than 5.4 (not
     25–30), so check the compass's position on the smallest phone (§3.3a: shrink to 180 pt first).
     **Open:** cross-day passes (see DECISIONS.md "5.8 moon arc"); halo vs arc looks fine in the screenshot
     (it barely shows past the face); pinned bar (5.6).
     **Next:** (1) DEBUG onboarding trigger; (2) tap animation; (3) 5.5 AX reflow, then 5.6.
   - [x] **DEBUG onboarding trigger (2026-10-01):** `-forceOnboarding`, `-onboardingPage landing|upsell|declined`,
     and a DEBUG-only Show onboarding button at the bottom of the main screen. No stored state changes (checked
     in the simulator's defaults too). Absent from Release (`strings`). **Temporary: remove before the 1.0 App
     Store build.** Screenshots: `.agent-reports/debug-onboarding/`. 458 tests / 683 cases.
   - [x] **Tap animation (2026-10-01):** shared `PressFeedback` (scale 0.96 + opacity 0.8, 0.15 s spring; Reduce
     Motion: opacity only) in the primary, secondary and text-link styles and the ‹ › day buttons. Sentence
     tokens not done (inline links, open in DECISIONS.md). 461 tests / 687 cases. Screenshots:
     `.agent-reports/tap-animation/`. **Check on device:** tune the scale/opacity/spring by feel.
     **Next:** 5.5 AX reflow, then 5.6 pinned bar.
   - [x] **Onboarding, Location Services off / Never (2026-10-01):** Use my location opens Settings and stays on
     the upsell instead of showing "That's okay"; back allowed → main screen. Real Don't Allow unchanged.
     468 tests / 696 cases. Screenshots: `.agent-reports/onboarding-services-off/`. **Check on device:** that the
     Settings URL lands on Moon Signal's page (the simulator showed Settings' last page).
   - [x] **Show onboarding in TestFlight (2026-10-01):** the button shows in DEBUG and TestFlight
     (`BuildChannel.isTestFlight`, the `sandboxReceipt` check), not App Store; launch arguments stay DEBUG-only.
     **Temporary: remove the button and `BuildChannel` before the 1.0 App Store build** (and Forget saved place
     beside it, 2026-10-06). 473 tests / 706 cases.
     Findings: `.agent-reports/testflight-onboarding-button/`. **Check in TestFlight:** the button is there.
   - [x] **App icon (2026-10-01):** the Moon Signal design replaces the placeholder (`MoonSignal-AppIcon-*`):
     Dark in both the default and dark slots (the app is dark-only, so there's no light design), Tinted for
     tinted. **Check on device:** home screen in default, dark and tinted. In TestFlight build 4.
   - [ ] **Compass 1.1 (decided 2026-10-02, build before 5.5):** [COMPASS-1.1.md](COMPASS-1.1.md) §7, one commit
     each: 5.4.1 Up now row + lock highlight; 5.4.2 dial (needle, ticks, numbers, serif cardinals, crosshair);
     5.4.3 accuracy notes under the readout; 5.4.4 target labels outside the arc + pulse; 5.4.5 sentence
     ("Where can I find / the moon today / in [city]?"). **5.4.1 done** (1fa2bed, bb6e4d2; scheme fix 6044e4c).
     **Next:** sensor threshold fix (§5a), then 5.4.2–5.4.5, then **5.4.6 spacing pass** (§9) after Tessa's device
     check, then the pinned-bar rule (§6), then 5.5.
   - [x] **5.9 Launch loader (decided 2026-10-02, after 5.4.6):** [LOADER.md](LOADER.md). Under 400 ms soft fade;
     over 400 ms the centred phase-cycle moon only (skeleton dropped 2026-10-03). Fixes the "dummy main screen" launch bug
     (DESIGN-REVIEW.md). Order (Tessa, 2026-10-03): 5.4.8 + 5.6 → **5.9** → 5.5 last.
     - [x] **Build 5.9 (2026-10-05):** as LOADER.md §8. Fix inside 400 ms: no loader, the screen fades in (250 ms);
       past that the 140 pt phase-cycle moon, forward, 4.8 s month, glow brightest at full, held ≥ 700 ms, cross-fade.
       Nothing else on screen while loading (no pinned bar, DEBUG readout, Show onboarding, "a city"). Reduce
       Motion: still full moon, glow fades. VoiceOver: announced once, then focus to the sentence. DEBUG
       `-screenState loading`. **Open for Tessa:** no failed-fetch note on a launch timeout (LOCATION.md §3 says
       quiet; LOADER.md §2 mentions a note). Simulator only: Reduce Motion and VoiceOver not checked on screen.
       Report, 20 shots + 4 contact sheets: `.agent-reports/5.9/`. **552 tests / 843 cases, all pass.**
       **Next:** Tessa's device check (a real slow fix), then 5.5 AX reflow last.
     - [x] **Build 5.9.1 (2026-10-05):** Tessa's device check found a multi-second blank launch, no moon (LOADER.md
       §9). Three commits. (1) Not reproduced on the T2 iPhone (~10 cold launches, all ready in 0.25–0.45 s; moon
       on screen at 579 ms with a slowed fix); fixed at the likely cause, `locationServicesEnabled()` on the main
       thread (now read only for not determined / denied), and the 4.8 retry no longer cancels the launch fetch.
       os_signposts kept. (2) Content loads in (sentence → card → compass, 8 pt rise, 300 ms, 70 ms stagger), no
       whole-screen fade; same after the phase cycle (it fades out 200 ms). (3) Loader month starts at a waxing
       crescent, 25% lit. Report, recordings, contact sheets: `.agent-reports/5.9.1/`. **562 tests / 857 cases,
       all pass.** **Open for Tessa:** device check of a real home-screen launch; no Instruments trace (blocked in
       this session); the system launch screen is black, not `bg` (a possible "scrim" flash, not changed).
       **Next:** Tessa's device check, then 5.5 AX reflow last.
     - [ ] **Build 5.9.2 (2026-10-06):** location messages, recovery Aha and loader accessibility (LOADER.md §10).
       Parts 1–5 of 6 are built: `bg` launch screen; waxing-gibbous hold phase and entrance; no-place message
       states; recovery-only Aha and moon flight; message layout that measures the actual Dynamic Type content,
       shrinks/lifts the moon and steps headline/body to 0.8× when needed, then scrolls as the AX fallback.
       Visual matrix: all five messages × iPhone 17 / SE 3 × default / AX1 / AX5 pass. Primary CTA is exactly
       56 pt high throughout; all text/actions remain accessible and every overflow state scrolls successfully.
       Eight lean screenshots and the full findings are in `.agent-reports/5.9.2/5-ax/`.
       **918 / 918 tests pass. Next (Tessa, 2026-10-06):** review and polish the main location flows and animations
       at default text size: fast/slow launch, messages, permission outcomes, return from Settings, retry, city
       search, saved-place fallback and recovery → Aha → main screen. Check entrance/cycle/hold, greeting timing
       and flight into the card; record simulator findings and remaining device checks.
       **Deferred:** §10.6 Reduce Motion and VoiceOver (6/6), and other accessibility work, including the invisible
       outgoing searching label's VoiceOver exposure. Preserve the completed small-screen and large-text layouts.
       **Flow pass, part 1 (2026-10-06):** Aha waited only 1.8 s from the hold phase, by which time the moon had passed
       full, so its text came in over a dark moon. Fixed: the run-out to full now happens under the label, and Aha
       comes in at full (up to 1.85 s later). **919 cases pass.** **Open for Tessa:** (A) known-reason messages take ~3.3 s
       with a fast spin before the stop; (B) a fix just past 400 ms shows a half-entered loader. Findings:
       `.agent-reports/5.9.2/main-flows/findings.md`. **Next:** re-record recovery → Aha, then walk permission / Settings /
       search flows on screen.
       **Flow pass, Tessa's calls (2026-10-06):** (A) a known reason holds the moon, message at ~1.55 s; (B) loader at least
       1.1 s; (C) Aha's run to full starts at the fix (no 1.8 s minimum, label ≥ 0.7 s). Plus **Forget saved place**
       (DEBUG / TestFlight, temporary) beside Show onboarding. **923 cases pass.** Installed on the T2 iPhone for her check.
     - [x] **Build 5.4.1 [spike] (2026-10-02):** Up now row + lock highlight, two commits. The row shows only where the
       compass does (today, Here / Nearby) and refreshes on the compass's tick: **decide** whether it should
       show for any place (DECISIONS.md 2026-10-02 as built). Moonrise/Moonset are now boxed cells, the
       hairline between them is gone. **495 tests / 736 cases across 37 suites**, all pass (iPhone 17 sim).
       Report: `.agent-reports/5.4.1/`. Not yet checked on a 375 pt phone or on device.
     - [x] **Fix (2026-10-02):** compass sensors start when any part of it is visible (threshold 0.1).
     - [x] **Builds 5.4.2–5.4.5 [spike] (2026-10-02):** dial (needle, ticks, numbers, serif cardinals, crosshair);
       accuracy notes under the readout; target labels outside the arc + Moon pulse; sentence "Where can I find /
       the moon today / in …?". **504 tests / 750 cases across 38 suites**, all pass. Not on device yet: tick shimmer, pulse, haptics.
     - [ ] **Fit (2026-10-02, `.agent-reports/5.4-fit/`):** on load at the default size, iPhone 17 with a good
       heading: dial face ends 6 pt above the screen bottom, the arc 10 pt past it; iPhone SE: the dial is ~160 pt
       below the fold. **Decide the pinned-bar rule (§6) next.**
     - [x] **Build 5.4.6a [spike] (2026-10-02):** card header row (glyph · date over "Phase · N% lit" · ‹ ›),
       tighter rise/set, Up now pill / "● Rises …" line (COMPASS-1.1.md §9.2). Builds; previews in
       `.agent-reports/5.4.6/`. **Tests not run** (test runner can't launch in this environment); run them next.
       **Next:** 5.4.6b (dial, spacing, fit report), 5.4.6c (bottom bar).
     - [x] **Build 5.4.6b [spike] (2026-10-02):** dial 260 pt (by width; 233 on SE 3), gaps 28 / 32 / ~35, short needle,
       Moon at 12 on lock, even label gaps, sentence 1.2×, pill/readout 20 pt with small letters, phase line to 0.85×,
       label → time 2 pt, "After midnight" + next time (COMPASS-1.1.md §9.11). Fit: iPhone 17 dial + labels on screen
       (labels 22 pt into the home-indicator area); SE 3 dial centre on screen, face 72 pt below. Report and 78
       screenshots: `.agent-reports/5.4.6/`. **Tests not run** (runner can't launch here). **Next:** Tessa's device
       check, 5.4.6c (bottom bar).
     - [x] **Build 5.4.6c [spike] (2026-10-03):** notes in a bar fixed above the home indicator (Precise off with Use
       Precise, low accuracy, Nearby, aha; one at a time), the dial dims in low accuracy; §9.12: readout / pill 24 pt
       with 0.7× capitals, missing-cell labels aligned, "After midnight" in the time font, needle 28 pt, phase line
       always one line. Text in the bar capped at AX1; the bar holds its note while the sensors pause (COMPASS-1.1.md
       §9.13). On load a bar covers the dial's bottom (iPhone 17) or its centre (SE 3). Report and 84 screenshots:
       `.agent-reports/5.4.6/5.4.6c-bar.md`, `c/`. **521 tests / 797 cases, all pass** (Xcode's runner; three stale
       5.4.6b tests fixed). **Next:** Tessa's device check, then 5.6 (pinned bar).
     - [x] **Build 5.4.7 [spike] (2026-10-03):** Up now moves into the rise / set row as a middle column (glyph on a
       connector, solid rise → now, dotted now → set); moon down / other dates: two columns and a dim dotted line; the
       pill row and "● Rises …" line are gone (AX sizes keep the pill as a fallback). Card **46 pt shorter**, same
       height up and down; iPhone 17 dial face now 106 pt above the fold (COMPASS-1.1.md §9.14, §9.15). Fixed AX5
       "57° E…". Report and 36 screenshots: `.agent-reports/5.4.7/`. **528 tests / 809 cases, all pass** (Xcode's
       runner). **Open:** no-rise day wraps at 80%; no connector on the SE 3; moon down doesn't speak the next rise.
       **Next:** Tessa's device check of 5.4.6 / 5.4.7, then 5.6 (pinned bar).
     - [x] **Next (Tessa, 2026-10-03): 5.4.8 + 5.6 in one run**, one commit each, 5.4.8 first: smaller "After
       midnight" (COMPASS-1.1.md §9.16 item 1), then the pinned bar (§9.6; AX best effort). Then 5.9, then 5.5 last.
       Device check after 5.4.7 done (§9.16); the ‹ › bug is parked.
     - [x] **Build 5.4.8 [spike] (2026-10-03):** "After midnight" / "Not today" in their own 13 pt Young Serif,
       out of the columns' shared scale, in a time's slot (COMPASS-1.1.md §9.16 item 1, §9.17). **Below the spec's
       15–20 pt:** 15 pt can't fit one line beside Up now and Moonset on the SE 3 (13.3 pt max; 16.8 pt on the
       iPhone 17). **Tessa to confirm** 13 everywhere vs per phone. No-rise card now the same height as a normal day
       (181.3 / 181.5 pt). Report and 12 shots: `.agent-reports/5.4.8/`. **530 tests / 812 cases, all pass.**
     - [x] **Build 5.6 [spike] (2026-10-03):** pinned compass bar (COMPASS-1.1.md §9.6, §9.18): glass capsule with
       the live readout and Compass ↓ (scrolls to the compass), amber with the lock text on lock, on top of a bottom
       note; shows while the dial's centre is below the fold, and the sensors run while it does. At the default size
       it **never shows** on the iPhone 17 or SE 3 (5.4.8 card); it shows at xxxLarge and every AX size. AX best
       effort: "↓" button when "Compass ↓" doesn't fit; the AX breakages are listed for 5.5 in the report. Report,
       58 shots + contact sheets: `.agent-reports/5.6/`. **536 tests / 823 cases, all pass.**
       **Next:** Tessa's device check of 5.4.8 / 5.6 (and the 13 pt call), then 5.9 launch loader, then 5.5 AX
       reflow last.

5. [ ] Location: detect + search (Step 2)
   - Spec: **[LOCATION.md](LOCATION.md)** (decided 2026-09-25). Place model, CoreLocation one-shot fix,
     MapKit city search, last-viewed persistence, custom "location off" dialog, place time zones.
   - Plain functional screen for now; visual design comes later (design-led).
   - [x] §6 service layer + §7 service tests + Info.plist keys (see Done, above)
   - [x] `LocationViewModel`: §3 launch logic, §4 permission branches, 10 s timeout (cancels the fix)
   - [x] `LocationScreen` + `LocationOffDialog` (3 variants), and `AppInfo.name` from §9
   - [x] Wire the screen to the moon table. The app passes the chosen place into
     `SpikeMoonTableViewModel`. Its Mar Vista fixture is now only a default for previews
   - [ ] **§8 on a device or simulator, by hand.** Not verified by the agent. Tests cover the logic;
     these need a person:
     - fresh install shows no permission prompt until "Use my location" is tapped
     - real MapKit search + pick, without ever granting location
     - relaunch with location on shows the current city (the "Back to {City}" chip is gone, Decision C)
     - each dialog variant appears; "Open Settings" lands on Moonbeam's settings page
     - granting in Settings and returning fetches automatically
     - Dynamic Type at the largest sizes, and VoiceOver on the screen and dialog
   - [x] Step 2.1 search sheet + recents (SEARCH-RECENTS.md), built and unit-tested
   - [ ] **Step 2.1 device QA, by hand** (SEARCH-RECENTS.md §6):
     - [x] tapping the main-screen field opens the sheet with the field focused (confirmed on device 2026-09-26)
     - recents appear with no typing; 1 character filters them; 2+ shows type-ahead; clearing returns to recents
     - picking dismisses the sheet, loads the moon and moves that city to the top of recents
     - max 8, no duplicates, swipe to delete, recents survive a relaunch
     - the detected location never appears in recents
     - the location row closes the sheet and then runs the flow; with permission denied, the dialog
       shows and "Search instead" reopens the sheet
     - the location row is hidden when viewing the detected location
     - VoiceOver and Dynamic Type in the sheet
   - [ ] Time zone label says "GMT+10" for Sydney in `en_US`, not "AEST" (the system abbreviation;
     see DECISIONS.md). Decide in the design pass whether that's acceptable

6. [x] **Step 3 device QA, by hand** (DATE.md §7). Pushed 2026-09-28 (`6f13dd0`). **Passed on "T2 iPhone" 2026-09-28:**
   - ‹ / › move a day; tapping the date opens the calendar; tapping a day picks it and closes; the month/year wheel shows Done
   - Mar Vista on Oct 3 shows the no-moonrise state (pick Oct 3, or open the app that day)
   - Relaunch opens on today
   - **Deferred** (Tessa, 2026-09-28):
     - VoiceOver and Dynamic Type checks for the date row and sheet → DESIGN-REVIEW.md, Accessibility
     - Six-row month at the medium detent → DESIGN-REVIEW.md, Date control ("Calendar sheet header")
     - Background → foreground across the place's midnight (covered by unit tests; rare in practice)
     - Test target has no development team, so tests run on the iPhone 17 simulator only. Set a team
       under Signing & Capabilities to run tests on "T2 iPhone"

7. [ ] **Step 4 device QA, by hand** (COMPASS.md). The compass view is built (4.4); the simulator has no compass.
   1. [x] **Answered 2026-09-30:** with Precise off, iOS sends a true heading but reports ±81–86°, so the compass stays in low accuracy and never locks. Kept as is (DECISIONS.md 2026-09-30). Original check: true heading is valid under **approximate location**. `Info.plist` sets
      `NSLocationDefaultAccuracyReduced`; if iOS withholds `trueHeading` then, every reading is low
      accuracy and the compass never locks. With Precise Location off for Moon Signal, the heading
      should read and lock normally.
   2. The app stays in portrait when the phone is rotated.
   3. **Right after moonrise, the Moonrise and Moon targets overlap** (the moon is still where it
      rose). Note which label wins, and whether that's confusing. Expected per `CompassLock`: the
      nearer one wins, an exact tie goes to Moonrise, and once locked it holds until you turn more
      than 8° away. So it may stay "Moonrise" while the moon drifts from the rise point.
   4. **First device test 2026-09-29 (Tessa):** compass works at a basic level. Follow-ups to build,
      one commit each (COMPASS.md decision log, DECISIONS.md 2026-09-29):
      - [x] **4.5** Haptic tap on lock acquire. Built; **check on device:** one firm tap per lock,
        none on release or while holding, and none with Settings › Sounds & Haptics › System
        Haptics off
      - [x] **4.6** Proximity states: within 60 mi → shown (Nearby note), beyond → hidden (Far message);
        Turn On Location from the compass hint keeps the searched city, including after Settings.
        Built; **check on device:**
        - searched nearby city → "Directions for {City}" and a working lock
        - far city → the Far message only
        - with location off, the compass hint → prompt or Settings → back still shows the searched city
        - the main "Use my location" still switches to you
      - [x] **4.7** Remove the target rows under the dial (duplicate the moon table). Built; the dial
        now reads its targets to VoiceOver. **Check on device:** with VoiceOver on, swipe to the
        dial and hear "Targets: moonrise, …; moon, …"
   5. **Device test 2026-09-29 (Tessa), next fixes** — blocks the next TestFlight build:
      - [x] **4.8 + 4.9** Sensors stuck: "Compass accuracy is low" until Settings › Moon Signal ›
        Location was toggled off/on; and the compass gone after an overnight background. Likely one
        root cause (sensors not restarted on auth/accuracy change or foreground). Reproduce in a test,
        then fix. DEBUG-only readout (heading, accuracy, accuracyAuthorization, visibility, targets,
        lock, sensors running, haptic count) to diagnose on device.
        **Built** (DECISIONS.md 2026-09-29 "4.8 + 4.9"). **Check on device:**
        - hold the phone still on the compass for a few minutes: accuracy stays good
        - leave it backgrounded overnight: the compass is back in the morning
        - if either fails, send the DEBUG readout lines (accuracyAuthorization, detected, sensors)
      - [x] **Haptic** still missing after a lock (System Haptics on). **Works on the 337a7f1 build
        (Tessa, 2026-09-29).** That commit didn't touch the haptic path, so the earlier miss is
        unexplained; watch for it recurring
      - [x] **Low accuracy flip-flopping:** DEBUG readout showed real iOS accuracy crossing 15°
        (±11.8° → ±27.3° charging → ±13.4°), not a stuck state. Now hysteresis: enter above 25°,
        leave below 20° (DECISIONS.md 2026-09-29)
      - [x] **4.10** Inline low-accuracy reason (COMPASS.md §1 Accuracy). Built. **Check on device:**
        - turn Precise Location off for Moon Signal: in low accuracy, "Precise Location is off" +
          Open Settings, which lands on the app's page
        - with it on, near a charger or metal: the metal/magnets/charger tip
        - both lines clear once accuracy is back below ±20°

   6. **Device test 2026-09-30 (Tessa)** of 4.8–4.10:
      - [x] 4.10 Precise off → "Precise Location is off" + Open Settings. Appears after a pause or a
        relaunch, not always right after switching Precise off
      - [x] 4.10 interference tip comes and goes while charging (`full`, `interference`)
      - [x] Location off → compass hidden, Turn On Location hint
      - [x] 4.6 Nearby (LA, Los Feliz, Huntington Beach from Irvine) shows the compass and locks;
        Far (La Jolla) hides it
      - [ ] Still to check: phone held still for a few minutes; overnight background; Open Settings
        lands on the app's page; one haptic per lock
      - [x] **4.11** built (COMPASS.md §2, DECISIONS.md 2026-09-30). One commit:
        - Nearby note: "You're in {Detected city} but {City} is nearby"
        - Far message: "You're a bit too far from {City} to view the compass accurately"
        - Main-screen "Use my location" only on the empty first-launch state; the sheet row covers the rest
        - **Check on device:** LA from Irvine shows the new note and no button under the search field;
          La Jolla shows the new Far message; the sheet's row still switches to you; fresh install
          still shows the button and no prompt until it's tapped
      - [x] **4.12** built (COMPASS.md §1 Accuracy + §3 Privacy wording, DECISIONS.md 2026-09-30). One commit:
        - Remove `NSLocationDefaultAccuracyReduced`; new `NSLocationWhenInUseUsageDescription` text
        - `NSLocationTemporaryUsageDescriptionDictionary` key `Compass`; Use Precise Location →
          temporary full-accuracy request; "Always use Precise Location" → Settings; new reduced line
        - Aha line on reduced → full while visible
        - **Check on device:** delete and reinstall → the prompt shows Precise On and the new text;
          switch Precise off → the new line; Use Precise Location → iOS alert with our text → aha
          line → lock; relaunch later → asked again (temporary); "Always…" lands on the app's page
      - [x] **4.13** built: "City, ST" in the search field and compass copy (LOCATION.md "Place name on
        screen", DECISIONS.md 2026-09-30). One commit. **Check on device:** Irvine → "Irvine, CA";
        search Sydney, London, Paris, Tokyo, Singapore and note what each shows
      - **Device test 2026-09-30 1:49 PM (Tessa):** 4.12 new line + Use Precise Location → iOS alert with
        our text works. Two CTAs felt wrong; search misses Singapore/Tokyo, London, ON above London, UK
      - [x] **4.14** built. One button: remove "Always use Precise Location" (COMPASS.md §1). One commit
      - [x] **Step 2.2** built (fixes 1, 3, 2; one commit each). Search quality (SEARCH-RECENTS.md §0): filter, resolve-the-tapped-row, and ranking
        (smart, then closest) all decided. Before/after query table in latest.md. One commit per fix
      - [x] **4.15** built. Status bar: main-screen content must not slide under the clock. Use the iOS 26 top
        scroll edge effect (system fade/blur); solid bar background as fallback. One commit.
        *As built:* `.scrollEdgeEffectStyle(.soft, for: .top)` on the main `ScrollView`, plus the
        system bar material behind the status bar **before iOS 27 only** (`StatusBarBackdrop`; removed by
        Tessa's 2026-10-16 design revision so the shared background now continues into the safe area). Your
        iOS 26.6.2 screenshot 03 shows no edge effect at all for this bare `ScrollView`, and only an
        iOS 27 simulator is installed here, so the iOS 26 path is the documented fallback, checked on
        the simulator by forcing it. Both paths checked in light and dark: the clock stays readable.
        **Check on device:** scroll the main screen to the compass; the clock stays readable over the
        moon table and date control, in light and dark mode

8. [ ] **TestFlight build 3 (1.0 (3), prepared 2026-10-01).** Everything since build 2 (`55b64b3`): Design 1.1
   5.1–5.4 and 5.7 (theme, moon card, madlib sentence, compass restyle, onboarding), the 5.2/5.4 follow-ups and
   Step 2.2 fix 4. 5.5 (AX reflow) and 5.6 (pinned compass bar) are **not** in it. Release build checked: CFBundleVersion
   3, the four fonts + OFL texts and `PrivacyInfo.xcprivacy` in the bundle, `-resetOnboarding` compiled out,
   `ITSAppUsesNonExemptEncryption` false. 427 tests / 648 cases pass. **Archive and upload are Tessa's** (not done by the agent).
   **What testers should check:**
   - **Onboarding needs a fresh install.** An update from build 2 has a saved place or a location answer, so it goes
     straight to the main screen (by design). Delete the app, then install build 3:
     - Landing → Get started → upsell; no location prompt until **Use my location** is tapped
     - **Allow** (and, on a second reinstall, **Allow Once**) → main screen with your city
     - **Don't Allow** → "That’s okay" → **Got it** → "Where will the moon be tonight in 📍 a city?" with Use my location
     - **Don't Allow** → **Enable location** → turn location on in Settings → back in the app lands on the main screen
       with your city
     - **Search for a city instead** → search sheet, no prompt; Cancel → "a city"; force-quit and relaunch → no onboarding
   - **Upgrade from build 2** (don't delete): opens on the main screen with the last city; no onboarding
   - **Main screen look (Design 1.1):** dark theme and fonts; the sentence's 📅 / 📍 tokens open the calendar and the
     search; the moon card's ‹ ›, phase glyph, rise/set with "PM" smaller; the zone abbreviation for a far city
   - **Compass:** the new dial; marks move smoothly as you turn; lock pill + one haptic; the live Moon marker reads as
     the moon, not a second moonrise; low-accuracy and Nearby notes
   - **Text size:** onboarding at the largest size scrolls and every button can be reached (the main screen's AX
     layout is 5.5, not in this build)
   - **VoiceOver:** onboarding titles read as headings; the sentence then "Date, …" / "Place, …" buttons
   - Known, not fixed: onboarding text scrolls under the clock at large sizes; "That’s okay" copy is placeholder

9. [ ] **TestFlight build 4 (1.0 (4), prepared 2026-10-01).** Everything since build 3 (`64a99bc`):
   - **5.8 moon arc:** 196 pt dial, the moon's pass as an arc outside the rim (travelled hairline, dots to
     moonset), rise/set dots on it, the live Moon a 24 pt glyph riding it, heading marker beyond the arc.
   - **New app icon:** the Moon Signal design, with default, dark and tinted variants.
   - **Button tap animation:** buttons shrink slightly and dim while pressed (Reduce Motion: dim only). The sentence's
     📅 / 📍 tokens have **no pressed state yet** (open in DECISIONS.md).
   - **Onboarding Settings fix:** with Location Services off, or location set to Never, Use my location opens
     Settings instead of "That's okay"; back with location allowed → the main screen.
   - **Show onboarding button, TestFlight-only and temporary:** at the bottom of the main screen, reopens onboarding
     without deleting the app; writes no stored state. Hidden in App Store builds; remove before 1.0. The DEBUG
     launch arguments (`-forceOnboarding`, `-onboardingPage`) are **not** in this build.
   - Still **not** in it: 5.5 (AX reflow), 5.6 (pinned compass bar).

   Release build checked: CFBundleVersion **4** (MARKETING_VERSION 1.0); the four fonts in the bundle and in
   `UIAppFonts`, both OFL texts; `PrivacyInfo.xcprivacy` (no tracking, no collected data, UserDefaults `CA92.1`);
   forced dark; display name "Moon Signal"; minimum iOS 26.0; `ITSAppUsesNonExemptEncryption` false; the icon's
   default, dark and tinted renditions in `Assets.car`. Launch arguments: 0 `strings` hits for `-forceOnboarding`,
   0 symbols for the launch-argument code (`strings` can't see strings of 15 bytes or fewer, such as
   `-onboardingPage`; DECISIONS.md). 473 tests / 706 cases pass. **Archive and upload are Tessa's** (not done by
   the agent).
   **What testers should check:**
   - **Icon** on the home screen in default, dark and tinted (Home Screen → Edit → Customize)
   - **Moon arc:** it follows the moon over an evening (glyph moves along, hairline grows behind it); a pass that
     crosses midnight (moon up after 12 AM) still draws from the evening's rise; moon down shows the next pass dimmed
   - **Compass height:** the block is ~47 pt taller than build 3; on the **smallest phone**, check how far below the
     moon card it sits
   - **Button press feel:** Get started, Use my location, the ‹ › day buttons, Use Precise Location: does the shrink
     and dim feel right, too much or too little?
   - **Onboarding via Show onboarding** (bottom of the main screen): the whole flow again without deleting the app,
     then back to the main screen with your city unchanged
     - With location set to **Never** (Settings → Moon Signal → Location): Use my location opens Settings, not
       "That's okay"; set it to While Using and come back → main screen. Note where Settings opens (Moon Signal's
       page or somewhere else)
     - Also with Location Services off entirely (Privacy & Security → Location Services)

10. [x] **TestFlight builds 6 and 7 (1.0 (6), 1.0 (7), uploaded 2026-10-03; same content, uploaded twice; prepared as build 5).** Latest is **1.0 (7)**; the next upload is **8**. Everything since build 4 (`2be3270`): the Compass 1.1
   spike (COMPASS-1.1.md, 5.4.1–5.4.8) and 5.6:
   - **Sentence:** three lines, "Where can I find / the moon **today** / in 📍 Irvine, CA?" (another day reads "on Sat,
     Oct 3"); lines a little closer together.
   - **Moon card:** compact header (phase glyph · "Today · Fri, Oct 2" over "Last Quarter · 53% lit" · ‹ ›). With the
     moon up today: **↑ Moonrise · Up now · ↓ Moonset** in one row, the phase glyph on a line between them (solid
     rise → now, dotted now → set) and the live bearing under "Up now". Moon down or another day: rise and set with
     a dim dotted line. The card is the same height either way. A compass lock outlines the matching cell. A day with
     no moonrise shows "After midnight" (smaller) and the next time ("Sun 12:20 AM").
   - **Compass:** bigger dial (260 pt on a 6.3" phone), short needle, ticks, degree numbers, serif N / E / S / W,
     crosshair; readout and lock pill at the card's time size with smaller direction letters; "↑ Rise" / "↓ Set" /
     "Now" labels outside the arc; the Moon pulses until your first lock; locked on the Moon, it sits at 12 o'clock.
   - **Notes in a bottom bar** just above the home indicator: Precise off (with **Use Precise**), low accuracy (one
     line for every cause; the dial dims and won't lock), Nearby, and the "There you are!" line. One at a time.
   - **Sensors start as soon as any part of the compass is on screen** (it used to need half of it).
   - **5.6 pinned compass bar:** when the dial's centre is below the fold, a glass bar near the bottom shows the live
     heading and **Compass ↓** (scrolls to the dial); amber with the lock text when locked. At the default text size it
     doesn't appear on the iPhone 17 or SE 3 (the two measured); it shows with larger text.
   - Still **not** in it: 5.5 (AX reflow), 5.9 (launch loader). The TestFlight-only Show onboarding button is still
     there.

   Release build checked: CFBundleVersion **6** (MARKETING_VERSION 1.0; rebuilt after the 5 → 6 bump); the four fonts in the bundle and in
   `UIAppFonts`, both OFL texts; `PrivacyInfo.xcprivacy` (no tracking, no collected data, UserDefaults `CA92.1`);
   forced dark; display name "Moon Signal"; minimum iOS 26.0; `ITSAppUsesNonExemptEncryption` false; location
   purpose strings (When In Use, temporary `Compass`), no `NSLocationDefaultAccuracyReduced`; the icon's default,
   dark and tinted renditions in `Assets.car`. DEBUG-only code compiled out: 0 symbols for `DebugScreenState` or the
   compass's diagnostic readout, 0 `strings` hits for the launch arguments (`strings` can't see Swift strings of 15
   bytes or fewer, so the symbol check is the real evidence; DECISIONS.md). `CompassPinnedBar` is in.
   536 tests / 823 cases pass. **Archive and upload are Tessa's** (not done by the agent).
   **What testers should check:**
   - **Moon card, moon up today:** three columns; "Up now" and its bearing change as the moon moves (30 s); after the
     moon sets the middle column goes and **nothing below the card moves**
   - **In the morning:** the Moonrise column shows *tonight's* rise left of "Up now" (the moon rose last night). Does
     the solid line from it read as "rose at …"? (COMPASS-1.1.md §9.14 watch item)
   - **A no-moonrise day** (Irvine: Sat Oct 3, via ›): "After midnight" on one line, smaller, next to full-size times;
     the card no taller than the day before. Is 13 pt too small? (DECISIONS.md "5.4.8 as built")
   - **Compass:** dial size and spacing on your phone; turning feels smooth; the Moon's pulse stops after the first
     lock; locking on rise / set / Moon outlines the matching card cell, with one haptic
   - **Bottom bar:** turn Precise Location off (Settings → Moon Signal → Location) → the bar with Use Precise; tap it →
     the iOS alert → "There you are!" for ~3 s; near a charger or metal → the low-accuracy bar, dial dimmed; pick a
     nearby city → the Nearby bar
   - **Pinned bar:** Settings → Display & Brightness → Text Size, largest (or Accessibility → Larger Text): the bar
     shows near the bottom; **Compass ↓** scrolls to the dial and the bar goes; point at a target while it shows → the
     bar turns amber; with a note showing, the bar sits on top of it
   - **Smallest phone:** how far below the card the dial sits; any text that wraps or truncates
   - Known, not fixed: at large / AX text sizes the main screen still uses the old layout and some of it breaks
     (5.5; list in `.agent-reports/5.6/5.6-pinned-bar.md`); the tapped ‹ / › can float above the card for a moment
     when stepping days (parked, DESIGN-REVIEW.md "Date control")

Design-pass items (visuals, copy, a11y) are tracked in **[DESIGN-REVIEW.md](DESIGN-REVIEW.md)**.

## Open questions
- ~~Minimum iOS version (suggested 26+)~~ **Settled 2026-09-23:** deployment target is 26.0, and
  Swift 6 with complete strict concurrency is on. Both built and ran clean. Project *and* target
  deployment targets are both 26.0, so new targets inherit the right floor
- ~~Show illumination for the current time or for local midnight?~~ **Settled 2026-09-23:** tonight's
  local midnight, i.e. the end of the selected day. See DECISIONS.md and PRODUCT FR5
- Primary persona (confirm with design partner)
- Display name "Hello Luna" (2026-10-17; was "Moon Signal" (8ed1750), before that "Moonbeam"). Project name stays `moonbeam-app`. `AppInfo.name` and home-screen name both updated


_5.11.3 mock spacing follow-up, 2026-10-12: removed the standard-size hidden second middle-column detail line; guidance now sits closer to the bearing row. Amber bullet with 6 pt gap added to match the mock. Actual long copy may grow the card. Build and 11 layout/height checks passed; SE highlighted tile preview reviewed; phone check pending._
