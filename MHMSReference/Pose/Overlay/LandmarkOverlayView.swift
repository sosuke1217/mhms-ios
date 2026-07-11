import SwiftUI

struct LandmarkOverlayView: View {
    let image: UIImage
    let landmarks: MHMSLandmarkSet

    var body: some View {
        GeometryReader { geo in
            let size = fittedSize(imageSize: image.size, in: geo.size)
            let origin = CGPoint(
                x: (geo.size.width - size.width) / 2,
                y: (geo.size.height - size.height) / 2
            )

            ZStack {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: size.width, height: size.height)
                    .position(x: origin.x + size.width / 2, y: origin.y + size.height / 2)

                ForEach(Array(landmarks.presentLandmarks), id: \.id) { landmark in
                    let pt = CGPoint(
                        x: origin.x + landmark.point.x * size.width,
                        y: origin.y + landmark.point.y * size.height
                    )
                    Circle()
                        .fill(color(for: landmark.confidence))
                        .frame(width: 10, height: 10)
                        .position(pt)
                }
            }
        }
    }

    private func fittedSize(imageSize: CGSize, in container: CGSize) -> CGSize {
        let scale = min(container.width / imageSize.width, container.height / imageSize.height)
        return CGSize(width: imageSize.width * scale, height: imageSize.height * scale)
    }

    private func color(for confidence: Double) -> Color {
        if confidence >= 0.7 { return .green }
        if confidence >= 0.3 { return .yellow }
        return .red
    }
}
