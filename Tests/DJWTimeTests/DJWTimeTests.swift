import XCTest
@testable import DJWTime

final class DJWTimeTests: XCTestCase {
    func testExample() {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct
        // results.
        XCTAssertEqual(DJWTime().text, "Hello, World!")
    }

    static var allTests = [
        ("testExample", testExample),
    ]
}
