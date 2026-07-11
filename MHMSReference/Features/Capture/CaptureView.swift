import SwiftUI
import PhotosUI

struct CaptureView: View {
    @EnvironmentObject private var session: AppSession
    @State private var pickerItem: PhotosPickerItem?

    var body: some View {
        VStack(spacing: 16) {
            Text(MHMSConstants.safetyDisclaimer)
                .font(.caption)
                .foregroundStyle(.secondary)

            PhotosPicker(selection: $pickerItem, matching: .images) {
                Label("Select Test Image", systemImage: "photo")
            }
            .buttonStyle(.borderedProminent)

            if let image = session.selectedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 280)
                    .cornerRadius(8)
            }

            if session.isProcessing {
                ProgressView("Running Vision + Reach pipeline…")
            }

            if let error = session.errorMessage {
                Text(error)
                    .foregroundStyle(.red)
            }

            Button("Run Pose Detection") {
                Task {
                    await session.processSelectedImage()
                }
            }
            .disabled(session.selectedImage == nil || session.isProcessing)
            .buttonStyle(.bordered)

            if session.frame != nil {
                NavigationLink("Continue to Landmark Review") {
                    ReviewView()
                }
                .buttonStyle(.borderedProminent)
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Image Selection")
        .onChange(of: pickerItem) { _, newValue in
            Task {
                if let data = try? await newValue?.loadTransferable(type: Data.self),
                   let image = UIImage(data: data) {
                    session.selectedImage = image
                    session.frame = nil
                    session.result = nil
                }
            }
        }
    }
}
