import XCTest

/// That closing a stream actually lands on the offer.
///
/// `ProNudge` decides *when* to ask and is covered by unit tests. What those
/// cannot see is the wiring: the player reporting whether anything played, the
/// shell noticing the cover has gone, and a sheet coming up after a full-screen
/// cover has come down — the one SwiftUI arrangement in this app that has to be
/// sequenced rather than merely declared.
final class ProNudgeUITests: XCTestCase {

    override func setUp() {
        continueAfterFailure = false
    }

    private func launch(resettingNudge: Bool, failure: Bool = false) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = [
            "-kanal-source", ProcessInfo.processInfo.environment[failure ? "KANAL_FAILURE_PLAYLIST" : "KANAL_TEST_PLAYLIST"]
                ?? (failure ? "http://127.0.0.1:8733/failure.m3u" : "http://127.0.0.1:8733/films3.m3u"),
            "-kanal-play-channel", "0",
            "-AppleLanguages", "(en)",
        ]
        if resettingNudge { app.launchArguments.append("-kanal-reset-nudge") }
        app.launch()
        return app
    }

    /// Watch and close four streams. The first three are the app proving it
    /// works; the fourth is the first time it is allowed to ask for anything.
    func testTheOfferArrivesAfterTheAppHasProvedItself() {
        var app = launch(resettingNudge: true)
        var paywall = app.buttons["pro.close"]

        for round in 1...4 {
            let close = app.buttons["player.close"]
            XCTAssertTrue(
                close.waitForExistence(timeout: 30),
                "the player never opened on round \(round)"
            )
            // Give the stream a moment to actually reach the screen — a
            // playback that never started is deliberately never sold to.
            // A channel only counts as watched once it has played for twelve
            // seconds (`LiveChannelSession.confirmAfter`) — long enough to
            // tell a broadcast from the provider's ten-second "offline" clip. The
            // wait also has to cover the seconds the stream takes to start.
            RunLoop.current.run(until: Date().addingTimeInterval(36))
            // The controls have hidden themselves by then. A tap on the
            // picture brings them back, as it does for a person.
            if !close.isHittable {
                app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).tap()
                XCTAssertTrue(close.waitForExistence(timeout: 5), "the controls did not come back")
            }
            close.tap()

            if round < 4 {
                XCTAssertFalse(
                    paywall.waitForExistence(timeout: 3),
                    "the offer appeared on round \(round), before the app had shown it works"
                )
                app.terminate()
                app = launch(resettingNudge: false)
                paywall = app.buttons["pro.close"]
            }
        }

        XCTAssertTrue(
            paywall.waitForExistence(timeout: 10),
            "closing the fourth stream did not bring up the offer"
        )
    }

    /// A visible capsule is the button. Tapping beside its text must still
    /// stop playback and remove the full-screen player.
    func testFailureCloseButtonUsesItsWholeVisibleArea() {
        let app = launch(resettingNudge: false, failure: true)
        let close = app.buttons["player.failure.close"]
        XCTAssertTrue(close.waitForExistence(timeout: 90))

        close.coordinate(withNormalizedOffset: CGVector(dx: 0.12, dy: 0.5)).tap()

        XCTAssertTrue(
            close.waitForNonExistence(timeout: 5),
            "the failure panel remained after tapping inside the close capsule"
        )
        XCTAssertFalse(app.buttons["player.close"].exists, "the player remained presented")
    }
}
