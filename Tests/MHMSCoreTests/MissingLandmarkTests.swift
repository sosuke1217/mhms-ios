import XCTest
@testable import MHMSCore

final class MissingLandmarkTests: XCTestCase {
    func testMissingLandmarksRejectFrame() {
        let frame = MHMSFrame(
            landmarks: MHMSLandmarkSet(landmarks: [
                .nose: MHMSLandmark(id: .nose, point: MHMSPoint2D(x: 0.5, y: 0.1), confidence: 0.9)
            ]),
            imageWidth: 100,
            imageHeight: 200
        )
        let validation = ReachFrameValidator.validate(frame)
        XCTAssertFalse(validation.isUsable)
        XCTAssertEqual(validation.selectedSide, .unknown)
    }

    func testPartialSideStillUsable() {
        var set = MHMSLandmarkSet()
        set[.leftHip] = MHMSLandmark(id: .leftHip, point: MHMSPoint2D(x: 0.4, y: 0.8), confidence: 0.9)
        set[.leftShoulder] = MHMSLandmark(id: .leftShoulder, point: MHMSPoint2D(x: 0.4, y: 0.5), confidence: 0.9)
        set[.leftElbow] = MHMSLandmark(id: .leftElbow, point: MHMSPoint2D(x: 0.4, y: 0.2), confidence: 0.9)
        let frame = MHMSFrame(landmarks: set, imageWidth: 100, imageHeight: 200, sourceDescription: "still_image")
        let validation = ReachFrameValidator.validate(frame)
        XCTAssertTrue(validation.isUsable)
        XCTAssertEqual(validation.selectedSide, .left)
    }
}
