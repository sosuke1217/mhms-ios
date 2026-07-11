import Foundation

public enum ConfidenceAggregator {
    public static func meanConfidence(of landmarks: [MHMSLandmark]) -> Double {
        let present = landmarks.filter { !$0.isMissing }
        guard !present.isEmpty else { return 0 }
        return present.map(\.confidence).reduce(0, +) / Double(present.count)
    }

    public static func meanConfidence(
        ids: [MHMSLandmarkID],
        in set: MHMSLandmarkSet
    ) -> Double {
        let values = ids.compactMap { id -> Double? in
            guard let lm = set[id], !lm.isMissing else { return nil }
            return lm.confidence
        }
        guard !values.isEmpty else { return 0 }
        return values.reduce(0, +) / Double(values.count)
    }

    public static func aggregate(
        landmarkConfidence: Double,
        measurementConfidence: Double,
        weights: (landmark: Double, measurement: Double) = (0.6, 0.4)
    ) -> Double {
        let total = weights.landmark + weights.measurement
        guard total > 0 else { return 0 }
        return (landmarkConfidence * weights.landmark + measurementConfidence * weights.measurement) / total
    }
}
