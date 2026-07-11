import Foundation

public enum ReachFrameValidator {
    public static func validate(_ frame: MHMSFrame) -> ReachFrameValidation {
        var warnings: [String] = []
        let leftRequired: [MHMSLandmarkID] = [.leftShoulder, .leftElbow, .leftHip]
        let rightRequired: [MHMSLandmarkID] = [.rightShoulder, .rightElbow, .rightHip]

        let leftMissing = frame.landmarks.required(leftRequired)
        let rightMissing = frame.landmarks.required(rightRequired)

        let leftOK = leftMissing.isEmpty
        let rightOK = rightMissing.isEmpty

        let selected: ReachSide
        var missing: [MHMSLandmarkID] = []

        if leftOK && rightOK {
            selected = preferredSide(in: frame.landmarks)
            warnings.append("Bilateral landmarks available; scoring primary side: \(selected.rawValue).")
        } else if leftOK {
            selected = .left
            missing = rightMissing
            warnings.append("Right-side landmarks incomplete; using left side.")
        } else if rightOK {
            selected = .right
            missing = leftMissing
            warnings.append("Left-side landmarks incomplete; using right side.")
        } else {
            selected = .unknown
            missing = Array(Set(leftMissing + rightMissing))
            warnings.append("Insufficient landmarks for Reach ROM metrics.")
        }

        if frame.sourceDescription == "still_image" || frame.sourceDescription.contains("still") {
            warnings.append("Still-image capture is a protocol deviation from multi-phase Reach protocol.")
        }

        return ReachFrameValidation(
            isUsable: selected != .unknown,
            missingRequired: missing,
            warnings: warnings,
            selectedSide: selected
        )
    }

    private static func preferredSide(in set: MHMSLandmarkSet) -> ReachSide {
        let leftWristY = set[.leftWrist]?.point.y ?? 1
        let rightWristY = set[.rightWrist]?.point.y ?? 1
        // Smaller y (top of image) ≈ higher elevation
        return leftWristY <= rightWristY ? .left : .right
    }
}
