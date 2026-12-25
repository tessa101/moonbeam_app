# Day trip: what a day's card shows

Status: issues 1–2 built 2026-12-12 (not built in Xcode yet); issue 3 planned, needs decisions (§4). From Tessa's
testing in Irvine, CA, sent from her other chat.

## 1. Rule

A day owns the trip that **rises** on it: rise, then set, even next morning. Never start a day with a set. No
"no moonrise" state. (PRODUCT FR6.)

## 2. Issue 1: next-morning rise called "tonight" (built)

Dec 11, 7:10 PM (set 7:02 PM) read "Set for today · Back late tonight, 9:41 AM", footnote "Rises after midnight at
9:41 AM"; same on Nov 8 at 6:50 AM.

- Up now: "Back late tonight, 12:20 AM" only for a rise before `UpNowFormatter.lateTonightCutoffHour` (5 AM)
  tomorrow; otherwise "Rises tomorrow, 9:41 AM"; further out "Rises Sun 9:41 AM".
- Footnote (`MoonVoice`): no longer repeats a next rise that's after today (Up now says it); returns `nil` then,
  or "Full moon today." / the new-moon line on those days. "No moonrise today" / "No moonset today" are gone: those
  cases fall through to the usual copy, or "Sets tomorrow at 1:10 AM."

## 3. Issue 2: next-day set read like this morning (built)

Nov 24: rise 4:42 PM, set 6:46 AM; the 6:46 AM was this morning's set, from the trip before.

- `MoonTableViewModel.shownSet` is the first set after the day's rise (today's, tomorrow's, or the day after's). The
  set column shows it. When it's after the selected day: "↓ Sets tomorrow" (spoken "Moonset tomorrow at …") only
  while viewing today; on any other day the weekday, "↓ Sets Thu" (spoken "Moonset Thursday at …"). Tessa,
  2026-12-22, after Dec 23's card said "tomorrow" about Dec 24. While the moon is up today, the live "↓ Sets" also
  reads "↓ Sets tomorrow" for a set after midnight. The next day is looked up only when the day's set doesn't follow its rise.
- The compass's moonset target and the location-off ring use the same set (`CompassContext.tripSet`), so the lock
  and the card agree. The map already used `shownSet`.
- Header: a principal phase that falls on the day names it ("Full Moon · 99% lit"), so it matches the footnote's
  "Full moon". The percentage is still tonight's midnight's (FR5).

## 4. Issue 3: the missing trip (planned; decisions needed)

Nov 25, 7:54 AM: today showed last night's trip (rose Nov 24, sets 7:59 AM) and Nov 26 showed the 26th's, so the trip
rising Nov 25 evening never appeared.

Plan:
1. Today's main row always shows today's own trip: rise, "Not up yet · in Xh Ym", "Sets tomorrow". Today, the card
   now uses the live pass ("↑ Rose", "↓ Sets") whenever the moon is up; that becomes: only when the pass rose today.
   `CompassViewModel.updateUpNow` treats last night's moon as "down" for Up now.
2. While last night's moon is still up, a footnote: "Last night's moon is still up, low in the WNW. Sets 7:59 AM."
   It goes once it sets.
3. A "Now" marker on the compass for that moon (the dial already draws a live Moon target while it's up; label it
   "Now"), gone after it sets.
4. The previous day's card shows that trip live (Up now and the live moon on yesterday's card while its trip is up).
5. Future-day cards fill the empty footnote, e.g. "Up all night. Sets tomorrow at 9:05 AM."

Decisions for Tessa:
- **No rise of its own today** (the rise slips past midnight) while last night's moon is up: main row shows the next
  trip ("After midnight · 12:20 AM", "Sets tomorrow") plus the footnote? Proposed: yes.
- **Compass arc** while last night's moon is up: today's trip (matches the card) or the live pass (matches the moon
  dot)? Proposed: today's trip, with the "Now" moon dot off the arc.
- **"Now" marker**: a label beside the existing moon dot, or a different mark? Proposed: the existing dot plus "Now".
- **Yesterday's card live** (item 4) means running Up now and the live moon on a non-today date, a bigger change than
  1–3. Proposed: after 1–3 are checked on the phone.
- **Future-day footnote copy**: which cases? Proposed: "Up all night. Sets tomorrow at …" (rises before ~8 PM, sets
  after ~5 AM), "Up after midnight. Sets …", "Rises …, sets …" otherwise. Tessa to confirm the wording.

## 4a. Design canvas and Tessa's calls (2026-12-12 to 12-14)

Mockups: Claude Design canvas "Hello Luna: day tags and last night's moon" (https://claude.ai/artifact/RPyibfjRKcjkGSwhfqaQFE).
Settled in canvas comments and chat:
- Live moment, option 3 ("Now strip"): a one-line strip at the top of the card for the moon in the sky now ("Now ·
  Last night's moon, 286° WNW, 3° up · sets 7:59"). The row below is always today's trip, joined by the dotted line,
  with no "Not up yet" middle. The strip goes once last night's moon sets.
- Today's footnote while the strip shows: "Rises later this evening in the ENE." (the day's real direction). After
  last night's moon has set, the countdown goes in the footnote, not the strip: "Rises in 9h 37m, in the ENE."
- Days that aren't today get a short, day-neutral footnote, no "today": "Rises at noon. Sets after midnight." Both
  day-tag mockups use it.
Still open: day tag A (weekday tag beside the time, "12:53 AM Fri") or B (day in the column title, "↓ Sets Fri", as
built in 4d3d62f as "↓ Sets tomorrow"); the Nov 24 wording (proposed: header stays "Waning Gibbous · 99% lit",
footnote "Full this morning, still 99% lit tonight.", undoing the exact-phase header from 4d3d62f).

## 4b. After midnight: a once-a-day dialog, then a LIVE line (Tessa, 2026-12-22)

Case: checking after midnight (Dec 23, 12:30 AM). Today is the new day, so the card shows Dec 23's own trip (rise
4:28 PM, "↓ Sets tomorrow 7:45 AM"), while last night's moon (rose Dec 22, 3:20 PM, sets 6:42 AM) is still up.
Tessa thinks option 5, the bottom sheet, might work. Prototype 12 on the canvas:
- A sheet over today's card: LIVE badge, "Last night's moon is still up", where it is and when it sets, then
  **See last night's card** (slides to Dec 22's card, live: dimmed "↑ Rose", "Up now", "↓ Sets Wed 6:42 AM") and
  **Not now**.
- Dialog copy (Tessa's edit on the canvas, 2026-12-22): LIVE badge, then "Last night's moon is still up." (title,
  two lines, centred), "It sets at 6:42 AM today, in the WNW.", then See last night's card / Not now. The time and direction
  come from that moon's set.
- Changed from a bottom sheet to a centred dialog over a dark (85%) backdrop: a sheet left the card's footnote in
  view, so it either showed LIVE twice or swapped content when the sheet closed. The dialog covers the card, so the
  page behind already shows its final state and nothing changes when it closes.
- Closing it (Not now, or tapping outside) leaves a LIVE line in today's card, in place of the bullet footnote:
  "● LIVE  Last night's moon still up. Sets at 6:42 AM. ›" (Tessa, 2026-12-22). Tapping it goes to last night's
  card. Once that moon sets, the line goes and today's footnote returns ("Rises later today in the ENE."). Canvas:
  12 (interactive), 12b (closed, same day), 12c (after it sets).
- The sheet shows once per day, only on that day, and only when it's after midnight while the previous day's moon
  is still up (Tessa, 2026-12-22). After it's closed, the row alone carries it for the rest of that moon's time up.
  Since "still up after midnight" also covers the morning case (Nov 25, 7:54 AM), it's one pattern, not two.

## 5. Verify on the Mac

- `MoonTableTripTests`, `UpNowFormatterTests`, `MoonVoiceTests`, `MoonCardEdgeCaseTests`, `MoonTableViewModelTests`,
  `LocationViewModelCompassTests`, then the full suite.
- Watch layout at AX sizes: "↓ Sets tomorrow" is longer than "↓ Moonset" (`MoonCardHeightTests`,
  `RiseSetLayoutTests`, `AccessibilityFlowLayoutTests`).
- On the phone in Irvine: Nov 24 (Full Moon header, "Sets tomorrow 7:59 AM"), Dec 11 evening ("Rises tomorrow,
  9:41 AM", no repeated footnote).

## 4c. Built (2026-12-23)
- Today's card always shows today's own trip. After midnight, last night's moon no longer takes over its Rise/Set
  columns; the LIVE line in place of the footnote is the only sign of it, and it goes when that moon sets.
- The dialog shows once per place-calendar day (`OnboardingStore.lastNightPromptDay`), centred, 85% backdrop.
  "See last night's card" steps back a day; "Not now" or a tap outside closes it.
- Yesterday's card runs live while its own moon is up: "↑ Rose yesterday", Up now in the middle, its own
  "↓ Sets Wed", and the footnote "Last night's moon still up. Sets at 6:42 AM."
- Dimming (Tessa, 2026-12-23): only a rise that already happened while the moon is up, on today's card or
  yesterday's live card. Past days are not dimmed: you went there on purpose.
- The compass keeps its "Now" moon dot for last night's moon for now; Tessa may remove it after trying it.

## 4d. Day names on one line, and the move to last night's card (Tessa, 2026-12-24)

From Tessa's screenshots and recording at 6:13 AM on Dec 24. Supersedes "↓ Sets tomorrow" and "↑ Rose yesterday" above.
- **Labels:** both wrapped to two lines and set their column a line lower than the others. On screen a later set always
  has the short weekday ("↓ Sets Fri"), and last night's card says just "↑ Rose" (its rise is on the card's own date).
  VoiceOver still says "tomorrow" and "yesterday".
- **Move:** the card changed in one frame and the compass jumped, because last night's card was shorter. Now, from the
  dialog's button or the LIVE line, today's card slides off to the right (0.22 s) and last night's slides in from the
  left (0.38 s), the ‹ side. From the dialog it starts once the dialog has faded (0.25 s). The compass stays put: last
  night's card keeps the LIVE line's height. Reduce Motion: a fade, no slide.
- ‹ and › still change the day in place.
- Open: the date in the sentence changes at once, while the card is off screen.

## 4e. First build and test on the Mac (2026-12-24)

- Built with Xcode 27.2; full suite run. Tests that still expected last night's moon in today's columns now expect the
  LIVE line.
- **Fixed:** a day with no rise of its own (Oct 3, 2026) read "Set for today · Back late tonight" above "Last night's
  moon still up". It now counts down, "Not up yet · in 16h 27m", until that moon sets.
- **Card heights (§4d):** compared for each October morning with last night's moon up. iPhone 17: equal, except 4.5 pt
  on the no-rise day. SE width: up to 19 pt on a few days, where a column wraps, so the compass can still shift there.
- **See it any time:** launch a Debug build with `-screenState lastNight` (Irvine, Dec 23, 12:30 AM).
