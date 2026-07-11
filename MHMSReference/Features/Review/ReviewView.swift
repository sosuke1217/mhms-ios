import SwiftUI

struct ReviewView: View {
    @EnvironmentObject private var session: AppSession

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let image = session.selectedImage, let frame = session.frame {
                    LandmarkOverlayView(image: image, landmarks: frame.landmarks)
                        .frame(height: 320)
                        .background(Color.black.opacity(0.05))
                        .cornerRadius(8)

                    Text("Mapped MHMS Landmarks")
                        .font(.headline)

                    ForEach(frame.landmarks.presentLandmarks.sorted(by: { $0.id.rawValue < $1.id.rawValue }), id: \.id) { lm in
                        HStack {
                            Text(lm.id.rawValue)
                            Spacer()
                            Text(String(format: "%.0f%%", lm.confidence * 100))
                                .monospacedDigit()
                        }
                        .font(.footnote)
                    }

                    NavigationLink("View Reach Result") {
                        ResultsView()
                    }
                    .buttonStyle(.borderedProminent)
                } else {
                    Text("No landmarks available. Go back and run detection.")
                }
            }
            .padding()
        }
        .navigationTitle("Landmark Review")
    }
}
