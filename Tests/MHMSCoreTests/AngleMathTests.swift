import XCTest
@testable import MHMSCore

final class AngleMathTests: XCTestCase {
    func testRightAngle() {
        let a = MHMSPoint2D(x: 0, y: 0)
        let b = MHMSPoint2D(x: 0, y: 1)
        let c = MHMSPoint2D(x: 1, y: 1)
        let angle = AngleMath.angleDegrees(a: a, b: b, c: c)
        XCTAssertEqual(angle, 90, accuracy: 0.01)
    }

    func testShoulderFlexionProxyRange() {
        let hip = MHMSPoint2D(x: 0.5, y: 0.8)
        let shoulder = MHMSPoint2D(x: 0.5, y: 0.5)
        let elbowOverhead = MHMSPoint2D(x: 0.5, y: 0.1)
        let flexion = AngleMath.shoulderFlexionProxyDegrees(
            hip: hip,
            shoulder: shoulder,
            elbow: elbowOverhead
        )
        XCTAssertGreaterThan(flexion, 150)
        XCTAssertLessThanOrEqual(flexion, 180)
    }
}
