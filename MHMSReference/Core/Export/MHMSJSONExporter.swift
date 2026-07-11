import Foundation

public enum MHMSJSONExporter {
    public static func encode(_ result: MHMSAssessmentResult) throws -> Data {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601
        return try encoder.encode(result)
    }

    public static func encodeString(_ result: MHMSAssessmentResult) throws -> String {
        let data = try encode(result)
        guard let string = String(data: data, encoding: .utf8) else {
            throw MHMSExportError.encodingFailed
        }
        return string
    }
}

public enum MHMSExportError: Error {
    case encodingFailed
}
