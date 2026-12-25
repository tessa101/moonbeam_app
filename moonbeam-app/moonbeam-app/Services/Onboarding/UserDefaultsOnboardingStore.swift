//
//  UserDefaultsOnboardingStore.swift
//  moonbeam-app
//

import Foundation

/// `OnboardingStore` backed by `UserDefaults`: a few Bools.
final class UserDefaultsOnboardingStore: OnboardingStore {

    // MARK: - Constants

    private static let completedKey = "onboardingCompleted"
    private static let firstFindPassKey = "hasSeenFirstFindPass"
    private static let locationPromptDismissedKey = "locationPromptDismissed"
    private static let endedOnNoCityKey = "onboardingEndedOnNoCity"
    private static let lastNightPromptDayKey = "lastNightPromptDay"

    // MARK: - State

    private let defaults: UserDefaults

    /// Injectable so tests get their own suite, and "survives a relaunch" can
    /// be tested with a second store over the same suite.
    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    // MARK: - OnboardingStore

    /// Absent reads as `false`: a new install hasn't seen onboarding.
    var isOnboardingCompleted: Bool {
        get { defaults.bool(forKey: Self.completedKey) }
        set { defaults.set(newValue, forKey: Self.completedKey) }
    }

    /// Absent reads as `false`: a new install's first ride gets the lap.
    var hasSeenFirstFindPass: Bool {
        get { defaults.bool(forKey: Self.firstFindPassKey) }
        set { defaults.set(newValue, forKey: Self.firstFindPassKey) }
    }

    /// Absent reads as `false`: a new install sees the prompt.
    var locationPromptDismissed: Bool {
        get { defaults.bool(forKey: Self.locationPromptDismissedKey) }
        set { defaults.set(newValue, forKey: Self.locationPromptDismissedKey) }
    }

    /// Absent reads as `false`: a new install hasn't ended on `noCity`.
    var endedOnNoCity: Bool {
        get { defaults.bool(forKey: Self.endedOnNoCityKey) }
        set { defaults.set(newValue, forKey: Self.endedOnNoCityKey) }
    }

    /// Absent reads as `nil`: the dialog hasn't shown yet.
    var lastNightPromptDay: String? {
        get { defaults.string(forKey: Self.lastNightPromptDayKey) }
        set { defaults.set(newValue, forKey: Self.lastNightPromptDayKey) }
    }

    // MARK: - DEBUG reset (DESIGN-1.1.md §5)

    #if DEBUG
    /// Launch argument that clears the flag, so onboarding can be re-run
    /// without reinstalling. It still only shows with no saved place and
    /// location permission not determined.
    static let resetLaunchArgument = "-resetOnboarding"

    /// Clears the flags if `arguments` carries `resetLaunchArgument`.
    func resetIfRequested(by arguments: [String]) {
        guard arguments.contains(Self.resetLaunchArgument) else { return }
        isOnboardingCompleted = false
        hasSeenFirstFindPass = false
        locationPromptDismissed = false
        endedOnNoCity = false
        lastNightPromptDay = nil
    }
    #endif
}
