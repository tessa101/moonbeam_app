//
//  TodayFootnote.swift
//  moonbeam-app
//

/// The bottom line of today's moon card: guidance ("Up at 4:29 PM. Look
/// east-northeast."), or the LIVE line about last night's moon.
///
/// `nonisolated`: an inert value.
nonisolated struct TodayFootnote: Equatable {
    let text: String
    let isLive: Bool
}
