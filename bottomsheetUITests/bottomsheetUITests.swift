//
//  bottomsheetUITests.swift
//  bottomsheetUITests
//
//  Created by juny kallukalam on 4/20/23.
//

import XCTest

final class bottomsheetUITests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // UI tests must launch the application that they test.
        let app = XCUIApplication()
        app.launch()

        // Use XCTAssert and related functions to verify your tests produce the correct results.
    }

    func testSheetCloseButtonAccessibilityAndDismissal() throws {
        let app = XCUIApplication()
        app.launch()

        let firstRowButton = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Juny")).firstMatch
        XCTAssertTrue(firstRowButton.waitForExistence(timeout: 5), "Expected list row button to exist")
        firstRowButton.tap()

        let sheetHeading = app.staticTexts["Sheet Heading"]
        XCTAssertTrue(sheetHeading.waitForExistence(timeout: 5), "Expected sheet heading to appear after tapping a list row")

        let closeButton = app.buttons["Close"]
        XCTAssertTrue(closeButton.waitForExistence(timeout: 5), "Expected Close button to be accessible by label")
        XCTAssertGreaterThanOrEqual(closeButton.frame.width, 44, "Close button width should be at least 44pt")
        XCTAssertGreaterThanOrEqual(closeButton.frame.height, 44, "Close button height should be at least 44pt")

        closeButton.tap()

        let dismissed = NSPredicate(format: "exists == false")
        expectation(for: dismissed, evaluatedWith: sheetHeading)
        waitForExpectations(timeout: 5)
        XCTAssertFalse(closeButton.exists, "Close button should no longer exist after dismissing the sheet")
    }

    func testLaunchPerformance() throws {
        if #available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 7.0, *) {
            // This measures how long it takes to launch your application.
            measure(metrics: [XCTApplicationLaunchMetric()]) {
                XCUIApplication().launch()
            }
        }
    }
}
