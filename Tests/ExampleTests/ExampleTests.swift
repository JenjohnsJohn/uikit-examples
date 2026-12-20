import XCTest
import UikitExamples

final class ExampleTests: XCTestCase {
    func testExample() throws {
        var counter = Counter()
        for _ in 0..<12 { counter.increment() }
        XCTAssertEqual(counter.value,9)
    }
}
