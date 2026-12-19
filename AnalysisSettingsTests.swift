import XCTest
@testable import ChessAssistantCore

final class AnalysisSettingsTests: XCTestCase {
    func testSettingsAreClamped() {
        var settings = AnalysisSettings()
        settings.depth = 99
        settings.multiPV = 0
        let valid = settings.validated()
        XCTAssertEqual(valid.depth, 40)
        XCTAssertEqual(valid.multiPV, 1)
    }
}
