import Foundation

/// Builds Standard Metric results (`RM-###` only).
public enum ReachMetricEngine {
    public static func metrics(
        measurements: [MHMSMeasurement],
        landmarks: MHMSLandmarkSet,
        validation: ReachFrameValidation
    ) -> [MHMSMetricResult] {
        var results: [MHMSMetricResult] = []

        let primaryFlexion = measurements.first {
            $0.id == "meas.shoulder_flexion.\(validation.selectedSide.rawValue)"
        }

        let romConf = ConfidenceAggregator.meanConfidence(
            ids: requiredIDs(for: validation.selectedSide),
            in: landmarks
        )

        results.append(
            MHMSMetricResult(
                metricID: "RM-101",
                name: "Shoulder Flexion Angle",
                value: primaryFlexion?.value,
                unit: "degrees",
                category: "Range of Motion",
                confidence: romConf,
                status: primaryFlexion?.value == nil ? "missing" : "computed"
            )
        )

        results.append(
            MHMSMetricResult(
                metricID: "RM-102",
                name: "Peak Elevation",
                value: primaryFlexion?.value,
                unit: "degrees",
                category: "Range of Motion",
                confidence: romConf,
                status: primaryFlexion?.value == nil ? "missing" : "provisional_still_image_proxy"
            )
        )

        let bilateral = measurements.first { $0.id == "meas.bilateral_flexion_difference" }
        results.append(
            MHMSMetricResult(
                metricID: "RM-103",
                name: "Bilateral Flexion Difference",
                value: bilateral?.value,
                unit: "degrees",
                category: "Range of Motion",
                confidence: bilateral == nil ? 0 : romConf,
                status: bilateral == nil ? "unavailable" : "computed"
            )
        )

        results.append(
            MHMSMetricResult(
                metricID: "RM-104",
                name: "ROM Confidence",
                value: romConf * 100,
                unit: "percentage",
                category: "Confidence",
                confidence: romConf,
                status: "computed"
            )
        )

        let overallLandmark = ConfidenceAggregator.meanConfidence(of: landmarks.presentLandmarks)
        results.append(
            MHMSMetricResult(
                metricID: "RM-601",
                name: "Assessment Confidence",
                value: overallLandmark * 100,
                unit: "percentage",
                category: "Integrated / Confidence",
                confidence: overallLandmark,
                status: "computed"
            )
        )

        return results
    }

    private static func requiredIDs(for side: ReachSide) -> [MHMSLandmarkID] {
        switch side {
        case .left: return [.leftHip, .leftShoulder, .leftElbow]
        case .right: return [.rightHip, .rightShoulder, .rightElbow]
        case .unknown: return []
        }
    }
}
