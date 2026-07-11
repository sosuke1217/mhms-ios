import XCTest
@testable import MHMSCore

final class LandmarkMappingTests: XCTestCase {
    func testLeftRightMapping() {
        let joints = [
            VisionJointSample(name: .leftShoulder, point: MHMSPoint2D(x: 0.4, y: 0.5), confidence: 0.9),
            VisionJointSample(name: .rightShoulder, point: MHMSPoint2D(x: 0.6, y: 0.5), confidence: 0.8)
        ]
        let set = ReachLandmarkMapper.map(joints: joints)
        XCTAssertEqual(set[.leftShoulder]?.id, .leftShoulder)
        XCTAssertEqual(set[.rightShoulder]?.id, .rightShoulder)
        XCTAssertEqual(ReachLandmarkMapper.opposite(.leftShoulder), .rightShoulder)
        // y flipped from Vision space
        XCTAssertEqual(set[.leftShoulder]?.point.y ?? -1, 0.5, accuracy: 1e-9)
    }

    func testLowConfidenceMarkedMissing() {
        let joints = [
            VisionJointSample(name: .leftElbow, point: MHMSPoint2D(x: 0.4, y: 0.4), confidence: 0.01)
        ]
        let set = ReachLandmarkMapper.map(joints: joints, confidenceThreshold: 0.1)
        XCTAssertTrue(set[.leftElbow]?.isMissing == true)
    }
}
