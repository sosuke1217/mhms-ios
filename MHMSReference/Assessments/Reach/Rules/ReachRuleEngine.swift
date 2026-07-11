import Foundation

/// Provisional rule flags derived from Standard Reach rules (RR-###).
/// Does not invent validated thresholds.
public enum ReachRuleEngine {
    public static func evaluate(metrics: [MHMSMetricResult]) -> [String] {
        var flags: [String] = []

        if let rm101 = metrics.first(where: { $0.metricID == "RM-101" }),
           let value = rm101.value {
            flags.append("RR-101: Shoulder flexion observed at \(String(format: "%.1f", value))° (provisional).")
            if value < 90 {
                flags.append("RR-104: Elevation capacity appears limited relative to provisional 90° screen (Not Yet Validated).")
            }
        } else {
            flags.append("RR-101: Shoulder flexion unavailable — missing landmarks.")
        }

        if let rm103 = metrics.first(where: { $0.metricID == "RM-103" }),
           let diff = rm103.value, diff > 15 {
            flags.append("RR-103: Bilateral difference \(String(format: "%.1f", diff))° exceeds provisional 15° screen (Not Yet Validated).")
        }

        if let rm104 = metrics.first(where: { $0.metricID == "RM-104" }),
           let conf = rm104.value, conf < 50 {
            flags.append("RR-105: ROM confidence low (\(String(format: "%.0f", conf))%).")
        }

        flags.append("Validation Status: Not Yet Validated — rule interpretations are provisional.")
        return flags
    }
}
