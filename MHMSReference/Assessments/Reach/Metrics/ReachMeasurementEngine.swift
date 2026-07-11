import Foundation

public enum ReachMeasurementEngine {
    public static func measure(
        frame: MHMSFrame,
        validation: ReachFrameValidation
    ) -> [MHMSMeasurement] {
        guard validation.isUsable else { return [] }

        var measurements: [MHMSMeasurement] = []

        if let flexion = flexion(for: validation.selectedSide, in: frame.landmarks) {
            measurements.append(flexion)
        }

        if let left = flexion(for: .left, in: frame.landmarks),
           let right = flexion(for: .right, in: frame.landmarks),
           let lv = left.value, let rv = right.value {
            measurements.append(
                MHMSMeasurement(
                    id: "meas.bilateral_flexion_difference",
                    name: "Bilateral Flexion Difference",
                    value: abs(lv - rv),
                    unit: "degrees",
                    inputs: [left.id, right.id]
                )
            )
        }

        return measurements
    }

    private static func flexion(
        for side: ReachSide,
        in set: MHMSLandmarkSet
    ) -> MHMSMeasurement? {
        let ids: (hip: MHMSLandmarkID, shoulder: MHMSLandmarkID, elbow: MHMSLandmarkID)
        switch side {
        case .left:
            ids = (.leftHip, .leftShoulder, .leftElbow)
        case .right:
            ids = (.rightHip, .rightShoulder, .rightElbow)
        case .unknown:
            return nil
        }

        guard
            let hip = set[ids.hip], !hip.isMissing,
            let shoulder = set[ids.shoulder], !shoulder.isMissing,
            let elbow = set[ids.elbow], !elbow.isMissing
        else { return nil }

        let degrees = AngleMath.shoulderFlexionProxyDegrees(
            hip: hip.point,
            shoulder: shoulder.point,
            elbow: elbow.point
        )

        return MHMSMeasurement(
            id: "meas.shoulder_flexion.\(side.rawValue)",
            name: "Shoulder Flexion (\(side.rawValue))",
            value: degrees,
            unit: "degrees",
            inputs: [ids.hip.rawValue, ids.shoulder.rawValue, ids.elbow.rawValue]
        )
    }
}
