import Foundation

public struct ReachFrameValidation: Equatable, Sendable {
    public var isUsable: Bool
    public var missingRequired: [MHMSLandmarkID]
    public var warnings: [String]
    public var selectedSide: ReachSide

    public init(
        isUsable: Bool,
        missingRequired: [MHMSLandmarkID],
        warnings: [String],
        selectedSide: ReachSide
    ) {
        self.isUsable = isUsable
        self.missingRequired = missingRequired
        self.warnings = warnings
        self.selectedSide = selectedSide
    }
}
