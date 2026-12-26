import Foundation
import Testing
@testable import FreefallApp

/// The display picked in Settings > Privacy > Displays reaches the session;
/// none picked follows the pointer.
@MainActor
@Test func theDisplayPickedInSettingsReachesTheSession() {
    let state = onboardingState()
    let url = URL(string: "ws://127.0.0.1:8765/v1/session")!
    state.pinnedDisplay = ""
    #expect(state.sessionConfig(at: url).pinnedDisplay == nil)
    state.pinnedDisplay = "display-key"
    #expect(state.sessionConfig(at: url).pinnedDisplay == "display-key")
}
