import Foundation

public struct MHMSFrame: Codable, Equatable, Sendable {
    public var index: Int
    public var timestamp: TimeInterval
    public var landmarks: MHMSLandmarkSet
    public var imageWidth: Double
    public var imageHeight: Double
    public var sourceDescription: String

    public init(
        index: Int = 0,
        timestamp: TimeInterval = 0,
        landmarks: MHMSLandmarkSet,
        imageWidth: Double,
        imageHeight: Double,
        sourceDescription: String = "still_image"
    ) {
        self.index = index
        self.timestamp = timestamp
        self.landmarks = landmarks
        self.imageWidth = imageWidth
        self.imageHeight = imageHeight
        self.sourceDescription = sourceDescription
    }
}
