import Foundation

/// Normalized or image-space 2D point used by MHMS landmark geometry.
public struct MHMSPoint2D: Codable, Equatable, Sendable {
    public var x: Double
    public var y: Double

    public init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }

    public static let zero = MHMSPoint2D(x: 0, y: 0)
}
