import Foundation

/// Standard Metric result. Metric IDs use `RM-###` only.
/// Do not place `overall_reach_score` here.
public struct MHMSMetricResult: Codable, Equatable, Sendable {
    public var metricID: String
    public var name: String
    public var value: Double?
    public var unit: String
    public var category: String
    public var confidence: Double?
    public var status: String

    public init(
        metricID: String,
        name: String,
        value: Double?,
        unit: String,
        category: String,
        confidence: Double? = nil,
        status: String = "computed"
    ) {
        self.metricID = metricID
        self.name = name
        self.value = value
        self.unit = unit
        self.category = category
        self.confidence = confidence
        self.status = status
    }
}
