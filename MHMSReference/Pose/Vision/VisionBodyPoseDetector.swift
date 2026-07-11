import Foundation
import Vision
import UIKit

@MainActor
public final class VisionBodyPoseDetector {
    public init() {}

    public func detect(in image: UIImage) async throws -> (joints: [VisionJointSample], size: CGSize) {
        guard let cgImage = image.cgImage else {
            throw VisionPoseError.invalidImage
        }

        let request = VNDetectHumanBodyPoseRequest()
        let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
        try handler.perform([request])

        guard let observation = request.results?.first else {
            throw VisionPoseError.noBodyDetected
        }

        let joints = try extractJoints(from: observation)
        let size = CGSize(width: cgImage.width, height: cgImage.height)
        return (joints, size)
    }

    private func extractJoints(from observation: VNHumanBodyPoseObservation) throws -> [VisionJointSample] {
        let mapping: [(VNHumanBodyPoseObservation.JointName, VisionJointName)] = [
            (.nose, .nose),
            (.neck, .neck),
            (.leftShoulder, .leftShoulder),
            (.rightShoulder, .rightShoulder),
            (.leftElbow, .leftElbow),
            (.rightElbow, .rightElbow),
            (.leftWrist, .leftWrist),
            (.rightWrist, .rightWrist),
            (.leftHip, .leftHip),
            (.rightHip, .rightHip),
            (.leftKnee, .leftKnee),
            (.rightKnee, .rightKnee),
            (.leftAnkle, .leftAnkle),
            (.rightAnkle, .rightAnkle),
            (.root, .root)
        ]

        var samples: [VisionJointSample] = []
        for (visionName, mhmsName) in mapping {
            guard let point = try? observation.recognizedPoint(visionName) else { continue }
            samples.append(
                VisionJointSample(
                    name: mhmsName,
                    point: MHMSPoint2D(x: Double(point.location.x), y: Double(point.location.y)),
                    confidence: Double(point.confidence)
                )
            )
        }
        return samples
    }
}

public enum VisionPoseError: LocalizedError {
    case invalidImage
    case noBodyDetected

    public var errorDescription: String? {
        switch self {
        case .invalidImage: return "Could not read image data."
        case .noBodyDetected: return "No human body pose detected."
        }
    }
}
