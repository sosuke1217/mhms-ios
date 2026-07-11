import Foundation
import UIKit
import SwiftUI

@MainActor
final class AppSession: ObservableObject {
    @Published var selectedImage: UIImage?
    @Published var frame: MHMSFrame?
    @Published var result: MHMSAssessmentResult?
    @Published var isProcessing = false
    @Published var errorMessage: String?
    @Published var jsonExport: String?

    private let detector = VisionBodyPoseDetector()

    func reset() {
        selectedImage = nil
        frame = nil
        result = nil
        errorMessage = nil
        jsonExport = nil
    }

    func processSelectedImage() async {
        guard let image = selectedImage else { return }
        isProcessing = true
        errorMessage = nil
        defer { isProcessing = false }

        do {
            let (joints, size) = try await detector.detect(in: image)
            let landmarks = ReachLandmarkMapper.map(joints: joints)
            let frame = MHMSFrame(
                index: 0,
                timestamp: Date().timeIntervalSince1970,
                landmarks: landmarks,
                imageWidth: Double(size.width),
                imageHeight: Double(size.height),
                sourceDescription: "still_image_from_photos"
            )
            self.frame = frame
            let assessment = ReachResultBuilder.runPipeline(frame: frame)
            self.result = assessment
            self.jsonExport = try MHMSJSONExporter.encodeString(assessment)
        } catch {
            self.errorMessage = error.localizedDescription
            self.frame = nil
            self.result = nil
            self.jsonExport = nil
        }
    }
}
