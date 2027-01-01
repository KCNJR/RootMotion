import XCTest

/// Opens the real app, plays the band, and takes App Store screenshots along the way.
/// To collect them: Product > Test, then open the test in the Report navigator.
final class JazzRootsUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testPlayAndStop() {
        let app = launch()
        let play = app.webViews.buttons["Play"]
        XCTAssertTrue(play.waitForExistence(timeout: 30), "The player didn't load")
        play.tap()
        XCTAssertTrue(app.webViews.buttons["Stop"].waitForExistence(timeout: 10), "The band didn't start")
        // End switches on and off, so the phone lists it as a switch rather than a button
        XCTAssertTrue(app.webViews.descendants(matching: .any)["End"].waitForExistence(timeout: 5), "No End button")
        Thread.sleep(forTimeInterval: 4)
        app.webViews.buttons["Stop"].tap()
        XCTAssertTrue(play.waitForExistence(timeout: 10), "The band didn't stop")
    }

    @MainActor
    func testStopsWhenLeavingTheApp() {
        let app = launch()
        let play = app.webViews.buttons["Play"]
        XCTAssertTrue(play.waitForExistence(timeout: 30))
        play.tap()
        XCTAssertTrue(app.webViews.buttons["Stop"].waitForExistence(timeout: 10))
        XCUIDevice.shared.press(.home)
        Thread.sleep(forTimeInterval: 2)
        app.activate()
        XCTAssertTrue(play.waitForExistence(timeout: 10), "The band should stop when the app goes to the background")
    }

    @MainActor
    func testScreenshots() {
        // Keys in order, as semitones above C, moving by 4ths from the first one
        func keys(from first: Int) -> String { "[" + (0..<12).map { String((first + $0 * 5) % 12) }.joined(separator: ",") + "]" }
        let charts = [
            ("1-rhythm-changes", "{pattern:'rhythm-changes',order:\(keys(from: 10)),at:0,bpm:160,count:false}"),
            ("2-bird-blues", "{pattern:'blues-bird',order:\(keys(from: 5)),at:0,bpm:140,count:false}"),
            ("3-two-five-one", "{pattern:'major-ii-v-i',order:\(keys(from: 0)),at:0,bpm:120,count:false}"),
            ("4-coltrane-changes", "{pattern:'coltrane-changes',dir:'down',order:\(keys(from: 0)),at:0,bpm:132,count:false}")
        ]
        for (name, state) in charts {
            let app = launch(state: state)
            let play = app.webViews.buttons["Play"]
            XCTAssertTrue(play.waitForExistence(timeout: 30))
            play.tap()
            Thread.sleep(forTimeInterval: 5)
            let shot = XCTAttachment(screenshot: app.screenshot())
            shot.name = name
            shot.lifetime = .keepAlways
            add(shot)
            app.terminate()
        }
    }

    @MainActor
    private func launch(state: String? = nil) -> XCUIApplication {
        let app = XCUIApplication()
        if let state { app.launchEnvironment["JAZZ_STATE"] = state }
        app.launch()
        return app
    }
}
