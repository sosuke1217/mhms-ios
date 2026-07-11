import Foundation

/// String keys aligned with Vision VNHumanBodyPoseObservation.JointName raw values.
public enum VisionJointName: String, CaseIterable, Sendable {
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
}
