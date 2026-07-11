import Foundation

/// MHMS landmark identifiers used by the Reach vertical slice.
/// Mapped from Apple Vision body pose joints at runtime.
public enum MHMSLandmarkID: String, Codable, CaseIterable, Sendable {
    case nose
    case neck
    case leftShoulder
    case rightShoulder
    case leftElbow
    case rightElbow
    case leftWrist
    case rightWrist
    case leftHip
    case rightHip
    case leftKnee
    case rightKnee
    case leftAnkle
    case rightAnkle
    case root

    public var isLeft: Bool {
        rawValue.hasPrefix("left")
    }

    public var isRight: Bool {
        rawValue.hasPrefix("right")
    }
}
