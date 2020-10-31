import XCTest
@testable import DJWTime

final class DJWTimeTests: XCTestCase {
    
    var turnBack:TurnBack?
    func testTime(){
        let expectation = self.expectation(description: "CounterTest")
        
        var counter = 0
        turnBack = TurnBack(duration: 0.1) {
            counter += 1
            print("counter: \(counter)")
        }.repeatation(times: 10).start()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            expectation.fulfill()
        }
        
        waitForExpectations(timeout: 2, handler: nil)
        XCTAssertEqual( counter, 10 )
    }
    
    func testTimeSingle(){
        let expectation = self.expectation(description: "CounterTest2")

        var counter = 0
        _ = TurnBack(duration: 1.0) {
            counter += 1
            print("single: \(counter)")
        }.start()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            expectation.fulfill()
        }
        
        waitForExpectations(timeout: 2, handler: nil)
        XCTAssertEqual( counter, 1 )
    }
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
