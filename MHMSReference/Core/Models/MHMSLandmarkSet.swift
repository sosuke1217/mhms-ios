import Foundation

public struct MHMSLandmarkSet: Codable, Equatable, Sendable {
    public var landmarks: [MHMSLandmarkID: MHMSLandmark]

    public init(landmarks: [MHMSLandmarkID: MHMSLandmark] = [:]) {
        self.landmarks = landmarks
    }

    public subscript(_ id: MHMSLandmarkID) -> MHMSLandmark? {
        get { landmarks[id] }
        set { landmarks[id] = newValue }
    }

    public func required(_ ids: [MHMSLandmarkID]) -> [MHMSLandmarkID] {
        ids.filter { id in
            guard let lm = landmarks[id] else { return true }
            return lm.isMissing || lm.confidence <= 0
        }
    }

    public var presentLandmarks: [MHMSLandmark] {
        landmarks.values.filter { !$0.isMissing }
    }
}
