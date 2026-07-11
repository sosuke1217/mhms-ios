import Foundation

public enum MHMSConstants {
    public static let mhmsStandardVersion = "v1.0.0-rc.1"
    public static let reachAssessmentName = "Reach"
    public static let implementationVersion = "0.1.0"
    public static let validationStatus = "Not Yet Validated"

    public static let safetyDisclaimer = """
    This reference implementation is for movement assessment research and development.
    It is not a medical diagnostic tool.
    """

    /// Provisional weights from Standard/Reach overall_scoring_algorithm.md
    public static let romWeight = 0.35
    public static let compensationWeight = 0.30
    public static let scapularWeight = 0.20
    public static let thoracicWeight = 0.15

    /// Provisional normative reference for shoulder flexion (degrees). Not validated.
    public static let provisionalShoulderFlexionReferenceDegrees = 180.0
}
