import Foundation

public enum AngleMath {
    /// Angle at vertex B formed by points A–B–C, in degrees [0, 180].
    public static func angleDegrees(
        a: MHMSPoint2D,
        b: MHMSPoint2D,
        c: MHMSPoint2D
    ) -> Double {
        let ba = MHMSPoint2D(x: a.x - b.x, y: a.y - b.y)
        let bc = MHMSPoint2D(x: c.x - b.x, y: c.y - b.y)
        let baLen = hypot(ba.x, ba.y)
        let bcLen = hypot(bc.x, bc.y)
        guard baLen > 1e-9, bcLen > 1e-9 else { return 0 }
        let cosTheta = max(-1.0, min(1.0, (ba.x * bc.x + ba.y * bc.y) / (baLen * bcLen)))
        return acos(cosTheta) * 180.0 / .pi
    }

    /// Angle of vector from origin→point relative to upward image axis.
    /// Image coordinates: y increases downward. Up vector = (0, -1).
    public static func elevationFromVerticalDegrees(
        origin: MHMSPoint2D,
        distal: MHMSPoint2D
    ) -> Double {
        let vx = distal.x - origin.x
        let vy = distal.y - origin.y
        let len = hypot(vx, vy)
        guard len > 1e-9 else { return 0 }
        // Dot with up (0, -1): (-vy) / len
        let cosTheta = max(-1.0, min(1.0, (-vy) / len))
        return acos(cosTheta) * 180.0 / .pi
    }

    /// Shoulder flexion proxy: angle between trunk vector (hip→shoulder) and humerus (shoulder→elbow),
    /// converted so ~0° = arm at side along trunk, ~180° = arm overhead.
    public static func shoulderFlexionProxyDegrees(
        hip: MHMSPoint2D,
        shoulder: MHMSPoint2D,
        elbow: MHMSPoint2D
    ) -> Double {
        let interior = angleDegrees(a: hip, b: shoulder, c: elbow)
        // When arm is overhead, interior angle near hip-shoulder-elbow is large;
        // report as flexion approximation clamped to [0, 180].
        return max(0, min(180, interior))
    }
}
