import Foundation

public struct VisionJointSample: Equatable, Sendable {
    public var name: VisionJointName
    /// Vision normalized coordinates (origin bottom-left).
    public var point: MHMSPoint2D
    public var confidence: Double

    public init(name: VisionJointName, point: MHMSPoint2D, confidence: Double) {
        self.name = name
        self.point = point
        self.confidence = confidence
    }
}

/// Maps Vision body pose joints into MHMS landmarks (top-left normalized).
public enum ReachLandmarkMapper {
    public static let jointToLandmark: [VisionJointName: MHMSLandmarkID] = [
        .nose: .nose,
        .neck: .neck,
        .leftShoulder: .leftShoulder,
        .rightShoulder: .rightShoulder,
        .leftElbow: .leftElbow,
        .rightElbow: .rightElbow,
        .leftWrist: .leftWrist,
        .rightWrist: .rightWrist,
        .leftHip: .leftHip,
        .rightHip: .rightHip,
        .leftKnee: .leftKnee,
        .rightKnee: .rightKnee,
        .leftAnkle: .leftAnkle,
        .rightAnkle: .rightAnkle,
        .root: .root
    ]

    public static func map(
        joints: [VisionJointSample],
        confidenceThreshold: Double = 0.1
    ) -> MHMSLandmarkSet {
        var set = MHMSLandmarkSet()
        for joint in joints {
            guard let landmarkID = jointToLandmark[joint.name] else { continue }
            let converted = CoordinateNormalizer.visionNormalizedToImageTopLeft(joint.point)
            let missing = joint.confidence < confidenceThreshold
            set[landmarkID] = MHMSLandmark(
                id: landmarkID,
                point: converted,
                confidence: joint.confidence,
                isMissing: missing
            )
        }
        return set
    }

    public static func opposite(_ id: MHMSLandmarkID) -> MHMSLandmarkID? {
        switch id {
        case .leftShoulder: return .rightShoulder
        case .rightShoulder: return .leftShoulder
        case .leftElbow: return .rightElbow
        case .rightElbow: return .leftElbow
        case .leftWrist: return .rightWrist
        case .rightWrist: return .leftWrist
        case .leftHip: return .rightHip
        case .rightHip: return .leftHip
        case .leftKnee: return .rightKnee
        case .rightKnee: return .leftKnee
        case .leftAnkle: return .rightAnkle
        case .rightAnkle: return .leftAnkle
        default: return nil
        }
    }
}
