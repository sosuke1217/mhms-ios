import XCTest
@testable import MHMSCore

final class CoordinateNormalizerTests: XCTestCase {
    func testVisionBottomLeftToTopLeft() {
        let vision = MHMSPoint2D(x: 0.25, y: 0.2)
        let image = CoordinateNormalizer.visionNormalizedToImageTopLeft(vision)
        XCTAssertEqual(image.x, 0.25, accuracy: 1e-9)
        XCTAssertEqual(image.y, 0.8, accuracy: 1e-9)
    }

    func testNormalizePixel() {
        let p = CoordinateNormalizer.normalizePixel(x: 50, y: 100, width: 200, height: 400)
        XCTAssertEqual(p.x, 0.25, accuracy: 1e-9)
        XCTAssertEqual(p.y, 0.25, accuracy: 1e-9)
    }
}
