import Foundation

/// Presentation helpers for Reach results (UI views live under Features/).
public enum ReachResultSummary {
    public static func overallScoreText(_ result: MHMSAssessmentResult) -> String {
        guard let score = result.overallReachScore else { return "—" }
        return String(format: "%.1f", score)
    }

    public static func confidencePercent(_ result: MHMSAssessmentResult) -> String {
        String(format: "%.0f%%", result.confidence.overallConfidence * 100)
    }
}
