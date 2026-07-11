import Foundation

/// Full Reach assessment result.
/// `overallReachScore` is algorithm output — not an RM metric ID.
public struct MHMSAssessmentResult: Codable, Equatable, Sendable {
    public var metadata: MHMSProtocolMetadata
    public var measurements: [MHMSMeasurement]
    public var metrics: [MHMSMetricResult]
    public var domainScores: [String: Double]
    /// Algorithm output field `overall_reach_score`.
    public var overallReachScore: Double?
    public var confidence: MHMSConfidenceResult
    public var landmarks: MHMSLandmarkSet
    public var ruleFlags: [String]

    public init(
        metadata: MHMSProtocolMetadata,
        measurements: [MHMSMeasurement],
        metrics: [MHMSMetricResult],
        domainScores: [String: Double],
        overallReachScore: Double?,
        confidence: MHMSConfidenceResult,
        landmarks: MHMSLandmarkSet,
        ruleFlags: [String] = []
    ) {
        self.metadata = metadata
        self.measurements = measurements
        self.metrics = metrics
        self.domainScores = domainScores
        self.overallReachScore = overallReachScore
        self.confidence = confidence
        self.landmarks = landmarks
        self.ruleFlags = ruleFlags
    }

    enum CodingKeys: String, CodingKey {
        case metadata
        case measurements
        case metrics
        case domainScores
        case overallReachScore = "overall_reach_score"
        case confidence
        case landmarks
        case ruleFlags
    }
}
