import Foundation

public enum CoordinateNormalizer {
    /// Vision returns normalized [0,1] with origin bottom-left.
    /// MHMS image overlay uses top-left origin, y down.
    public static func visionNormalizedToImageTopLeft(
        _ point: MHMSPoint2D
    ) -> MHMSPoint2D {
        MHMSPoint2D(x: point.x, y: 1.0 - point.y)
    }

    public static func clamp01(_ value: Double) -> Double {
        max(0, min(1, value))
    }

    public static func normalizePixel(
        x: Double,
        y: Double,
        width: Double,
        height: Double
    ) -> MHMSPoint2D {
        guard width > 0, height > 0 else { return .zero }
        return MHMSPoint2D(x: clamp01(x / width), y: clamp01(y / height))
    }
}
