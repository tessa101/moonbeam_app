//
//  SentenceDateWidth.swift
//  moonbeam-app
//

import UIKit

/// Finds the widest of the dates the title can show, so the title is sized
/// for that one and stays the same size on every date (COMPASS-1.1.md
/// §9.22). Which date is widest depends on the font and the locale, so it's
/// measured, once per set of dates.
@MainActor
enum SentenceDateWidth {

    private static var widest: [[String]: String] = [:]

    static func widest(of labels: [String]) -> String? {
        if let known = widest[labels] { return known }
        guard let font = UIFont(name: Theme.FontName.youngSerif, size: Theme.Fonts.sentenceSize) else {
            return labels.max { $0.count < $1.count }
        }
        let found = labels
            .map { (label: $0, width: ($0 as NSString).size(withAttributes: [.font: font]).width) }
            .max { $0.width < $1.width }?.label
        widest[labels] = found
        return found
    }
}
