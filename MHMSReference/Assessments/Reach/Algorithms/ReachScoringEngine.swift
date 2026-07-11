import Foundation

/// Produces domain scores and `overall_reach_score` (algorithm output only).
public enum ReachScoringEngine {
    public struct ScoreBundle: Equatable, Sendable {
        public var domainScores: [String: Double]
        public var overallReachScore: Double?
        public var notes: [String]
    }

    public static func score(metrics: [MHMSMetricResult]) -> ScoreBundle {
        var notes: [String] = []

        let flexion = metrics.first(where: { $0.metricID == "RM-101" })?.value
        let romScore: Double
        if let flexion {
            romScore = romScoreFromFlexion(flexion)
        } else {
            romScore = 0
            notes.append("ROM domain score unavailable — RM-101 missing.")
        }

        // Still-image limitation: compensation / scapular / thoracic are provisional neutral placeholders.
        let compensationScore = 70.0
        let scapularScore = 70.0
        let thoracicScore = 70.0
        notes.append("Compensation/scapular/thoracic domain scores are provisional placeholders for still-image milestone.")

        let overall =
            romScore * MHMSConstants.romWeight +
            compensationScore * MHMSConstants.compensationWeight +
            scapularScore * MHMSConstants.scapularWeight +
            thoracicScore * MHMSConstants.thoracicWeight

        return ScoreBundle(
            domainScores: [
                "rom_score": romScore,
                "compensation_score": compensationScore,
                "scapular_score": scapularScore,
                "thoracic_score": thoracicScore
            ],
            overallReachScore: (overall * 10).rounded() / 10,
            notes: notes
        )
    }

    /// Maps absolute difference from provisional 180° reference to 0–100 score
    /// using the ROM algorithm penalty spirit (Not Yet Validated).
    public static func romScoreFromFlexion(_ measured: Double) -> Double {
        let reference = MHMSConstants.provisionalShoulderFlexionReferenceDegrees
        let difference = abs(measured - reference)
        // Simple linear provisional mapping: 0° error → 100, 90° error → 0
        let score = max(0, min(100, 100 - (difference * (100.0 / 90.0))))
        return (score * 10).rounded() / 10
    }
}
