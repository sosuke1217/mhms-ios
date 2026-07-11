import SwiftUI

struct HomeView: View {
    @StateObject private var session = AppSession()

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                Text("MHMS iOS Reference")
                    .font(.largeTitle.bold())

                Text("Reach Assessment — vertical slice")
                    .font(.title3)

                Text("MHMS \(MHMSConstants.mhmsStandardVersion)")
                Text("Implementation \(MHMSConstants.implementationVersion)")
                Text("Validation: \(MHMSConstants.validationStatus)")
                    .foregroundStyle(.orange)

                Text(MHMSConstants.safetyDisclaimer)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .padding(.vertical, 8)

                NavigationLink("Select Image & Run Reach") {
                    CaptureView()
                }
                .buttonStyle(.borderedProminent)

                Spacer()
            }
            .padding()
            .navigationTitle("Home")
        }
        .environmentObject(session)
    }
}
