import XCTest
@testable import MHMSCore

final class ReachScoreStructureTests: XCTestCase {
    func testOverallScoreIsNotMetricID() throws {
        var set = MHMSLandmarkSet()
        set[.leftHip] = MHMSLandmark(id: .leftHip, point: MHMSPoint2D(x: 0.45, y: 0.85), confidence: 0.95)
        set[.leftShoulder] = MHMSLandmark(id: .leftShoulder, point: MHMSPoint2D(x: 0.45, y: 0.55), confidence: 0.95)
        set[.leftElbow] = MHMSLandmark(id: .leftElbow, point: MHMSPoint2D(x: 0.45, y: 0.15), confidence: 0.95)
        set[.leftWrist] = MHMSLandmark(id: .leftWrist, point: MHMSPoint2D(x: 0.45, y: 0.05), confidence: 0.9)

        let frame = MHMSFrame(
            landmarks: set,
            imageWidth: 1080,
            imageHeight: 1920,
            sourceDescription: "still_image_from_photos"
        )
        let result = ReachResultBuilder.runPipeline(frame: frame)

        XCTAssertNotNil(result.overallReachScore)
        XCTAssertFalse(result.metrics.contains(where: { $0.metricID.lowercased().contains("overall") }))
        XCTAssertEqual(result.metadata.validationStatus, "Not Yet Validated")
        XCTAssertEqual(result.metadata.assessmentName, "Reach")
        XCTAssertEqual(result.metadata.mhmsStandardVersion, "v1.0.0-rc.1")
        XCTAssertTrue(result.metrics.contains(where: { $0.metricID == "RM-101" }))
        XCTAssertTrue(result.metrics.contains(where: { $0.metricID == "RM-104" }))
        // Confidence separate from reliability note
        XCTAssertTrue(result.confidence.notes.contains(where: { $0.lowercased().contains("reliability") }))
    }

    func testROMScoreMapping() {
        let perfect = ReachScoringEngine.romScoreFromFlexion(180)
        XCTAssertEqual(perfect, 100, accuracy: 0.1)
        let mid = ReachScoringEngine.romScoreFromFlexion(135)
        XCTAssertEqual(mid, 50, accuracy: 0.1)
    }
}
