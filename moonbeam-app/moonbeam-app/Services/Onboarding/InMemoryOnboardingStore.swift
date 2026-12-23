//
//  InMemoryOnboardingStore.swift
//  moonbeam-app
//

import Foundation

#if DEBUG
/// `OnboardingStore` that forgets everything on deinit, for tests and
/// previews.
final class InMemoryOnboardingStore: OnboardingStore {

    var isOnboardingCompleted: Bool
    var hasSeenFirstFindPass: Bool
    var locationPromptDismissed: Bool
    var endedOnNoCity: Bool
    var lastNightPromptDay: String?

    init(
        isOnboardingCompleted: Bool = false,
        hasSeenFirstFindPass: Bool = false,
        locationPromptDismissed: Bool = false,
        endedOnNoCity: Bool = false,
        lastNightPromptDay: String? = nil
    ) {
        self.isOnboardingCompleted = isOnboardingCompleted
        self.hasSeenFirstFindPass = hasSeenFirstFindPass
        self.locationPromptDismissed = locationPromptDismissed
        self.endedOnNoCity = endedOnNoCity
        self.lastNightPromptDay = lastNightPromptDay
    }
}
#endif
