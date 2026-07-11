import Foundation

public struct MHMSLandmark: Codable, Equatable, Sendable {
    public var id: MHMSLandmarkID
    public var point: MHMSPoint2D
    /// Raw detector confidence in [0, 1].
    public var confidence: Double
    public var isMissing: Bool

    public init(
        id: MHMSLandmarkID,
        point: MHMSPoint2D,
        confidence: Double,
        isMissing: Bool = false
    ) {
        self.id = id
        self.point = point
        self.confidence = confidence
        self.isMissing = isMissing
    }

    public static func missing(_ id: MHMSLandmarkID) -> MHMSLandmark {
        MHMSLandmark(id: id, point: .zero, confidence: 0, isMissing: true)
    }
}
