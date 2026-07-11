import XCTest
@testable import MHMSCore

final class ConfidenceAggregatorTests: XCTestCase {
    func testMeanIgnoresMissing() {
        let landmarks = [
            MHMSLandmark(id: .leftShoulder, point: .zero, confidence: 0.8),
            MHMSLandmark.missing(.rightShoulder),
            MHMSLandmark(id: .leftElbow, point: .zero, confidence: 0.4)
        ]
        let mean = ConfidenceAggregator.meanConfidence(of: landmarks)
        XCTAssertEqual(mean, 0.6, accuracy: 1e-9)
    }

    func testAggregateWeights() {
        let overall = ConfidenceAggregator.aggregate(
            landmarkConfidence: 1.0,
            measurementConfidence: 0.0,
            weights: (0.5, 0.5)
        )
        XCTAssertEqual(overall, 0.5, accuracy: 1e-9)
    }
}
