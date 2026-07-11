import XCTest
@testable import MHMSCore

final class JSONEncodingTests: XCTestCase {
    func testJSONContainsOverallReachScoreKey() throws {
        var set = MHMSLandmarkSet()
        set[.rightHip] = MHMSLandmark(id: .rightHip, point: MHMSPoint2D(x: 0.55, y: 0.85), confidence: 0.9)
        set[.rightShoulder] = MHMSLandmark(id: .rightShoulder, point: MHMSPoint2D(x: 0.55, y: 0.55), confidence: 0.9)
        set[.rightElbow] = MHMSLandmark(id: .rightElbow, point: MHMSPoint2D(x: 0.55, y: 0.2), confidence: 0.9)

        let frame = MHMSFrame(landmarks: set, imageWidth: 800, imageHeight: 1200, sourceDescription: "still_image")
        let result = ReachResultBuilder.runPipeline(frame: frame)
        let data = try MHMSJSONExporter.encode(result)
        let json = try XCTUnwrap(String(data: data, encoding: .utf8))
        XCTAssertTrue(json.contains("overall_reach_score"))
        XCTAssertTrue(json.contains("Not Yet Validated"))
        XCTAssertTrue(json.contains("RM-101"))
        XCTAssertFalse(json.contains("\"metricID\" : \"overall_reach_score\""))
    }
}
