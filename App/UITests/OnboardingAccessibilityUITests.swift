import XCTest

final class OnboardingAccessibilityUITests: XCTestCase {
    func testContinueRemainsReachableAtLargestTextSize() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = [
            "-kanal-test-intro",
            "-AppleLanguages", "(en)",
            "-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryAccessibilityXXXL",
        ]
        app.launch()
        let button = app.buttons["onboarding.continue"]
        XCTAssertTrue(app.wait(for: .runningForeground, timeout: 15))
        for _ in 0..<12 {
            if button.exists && button.isHittable { break }
            app.swipeUp()
        }
        XCTAssertTrue(button.exists && button.isHittable, "Continue must be reachable by scrolling at the largest text size")
        button.tap()
        XCTAssertTrue(app.staticTexts["ONE LINK"].waitForExistence(timeout: 5))
    }
}
