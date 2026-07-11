import Foundation

public struct MHMSProtocolMetadata: Codable, Equatable, Sendable {
    public var mhmsStandardVersion: String
    public var assessmentName: String
    public var implementationVersion: String
    public var timestamp: Date
    public var validationStatus: String
    public var protocolDeviations: [String]
    public var captureMode: String
    public var poseBackend: String

    public init(
        mhmsStandardVersion: String = MHMSConstants.mhmsStandardVersion,
        assessmentName: String = MHMSConstants.reachAssessmentName,
        implementationVersion: String = MHMSConstants.implementationVersion,
        timestamp: Date = Date(),
        validationStatus: String = MHMSConstants.validationStatus,
        protocolDeviations: [String] = [],
        captureMode: String = "still_image_from_photos",
        poseBackend: String = "Apple Vision VNHumanBodyPoseObservation"
    ) {
        self.mhmsStandardVersion = mhmsStandardVersion
        self.assessmentName = assessmentName
        self.implementationVersion = implementationVersion
        self.timestamp = timestamp
        self.validationStatus = validationStatus
        self.protocolDeviations = protocolDeviations
        self.captureMode = captureMode
        self.poseBackend = poseBackend
    }
}
