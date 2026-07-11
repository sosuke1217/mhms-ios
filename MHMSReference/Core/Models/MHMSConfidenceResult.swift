import Foundation

/// Measurement confidence pathway — separate from reliability statistics.
public struct MHMSConfidenceResult: Codable, Equatable, Sendable {
    public var overallConfidence: Double
    public var landmarkConfidence: Double
    public var measurementConfidence: Double
    public var romConfidence: Double?
    public var notes: [String]

    public init(
        overallConfidence: Double,
        landmarkConfidence: Double,
        measurementConfidence: Double,
        romConfidence: Double? = nil,
        notes: [String] = []
    ) {
        self.overallConfidence = overallConfidence
        self.landmarkConfidence = landmarkConfidence
        self.measurementConfidence = measurementConfidence
        self.romConfidence = romConfidence
        self.notes = notes
    }
}
