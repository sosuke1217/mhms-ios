import Foundation

public struct MHMSMeasurement: Codable, Equatable, Sendable {
    public var id: String
    public var name: String
    public var value: Double?
    public var unit: String
    public var inputs: [String]
    public var notes: String?

    public init(
        id: String,
        name: String,
        value: Double?,
        unit: String,
        inputs: [String] = [],
        notes: String? = nil
    ) {
        self.id = id
        self.name = name
        self.value = value
        self.unit = unit
        self.inputs = inputs
        self.notes = notes
    }
}
