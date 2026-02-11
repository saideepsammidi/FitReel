import SwiftUI
import AVFoundation
import UIKit

struct CameraView: View {
    @EnvironmentObject var appState: AppState
    @Binding var isPresented: Bool
    @State private var capturedImage: UIImage?
    @State private var showImagePicker = false
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            if let image = capturedImage {
                // Preview captured image
                PreviewView(image: image, isPresented: $isPresented, capturedImage: $capturedImage)
            } else {
                // Camera interface
                CameraInterfaceView(capturedImage: $capturedImage, showImagePicker: $showImagePicker)
            }
        }
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(image: $capturedImage)
        }
    }
}

struct CameraInterfaceView: View {
    @Binding var capturedImage: UIImage?
    @Binding var showImagePicker: Bool
    
    var body: some View {
        VStack {
            Spacer()
            
            HStack(spacing: 40) {
                // Gallery button
                Button(action: {
                    showImagePicker = true
                }) {
                    Image(systemName: "photo.on.rectangle")
                        .font(.system(size: 28))
                        .foregroundColor(.white)
                        .frame(width: 60, height: 60)
                }
                
                // Capture button
                Button(action: {
                    // Simulate capture - in real app, would capture from camera
                    capturedImage = createPlaceholderImage()
                }) {
                    ZStack {
                        Circle()
                            .stroke(Color.white, lineWidth: 5)
                            .frame(width: 80, height: 80)
                        
                        Circle()
                            .fill(Color.white)
                            .frame(width: 65, height: 65)
                    }
                }
                
                // Flip camera button
                Button(action: {
                    // In real app, would flip camera
                }) {
                    Image(systemName: "camera.rotate")
                        .font(.system(size: 28))
                        .foregroundColor(.white)
                        .frame(width: 60, height: 60)
                }
            }
            .padding(.bottom, 40)
        }
        .overlay(alignment: .topLeading) {
            Button(action: {
                // Close camera
            }) {
                Image(systemName: "xmark")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
            }
            .padding()
        }
        .overlay(alignment: .top) {
            Text("Show off your fit! 📸")
                .font(.headline)
                .foregroundColor(.white)
                .padding()
                .background(
                    Capsule()
                        .fill(Color.black.opacity(0.5))
                )
                .padding(.top, 60)
        }
    }
    
    private func createPlaceholderImage() -> UIImage {
        let size = CGSize(width: 400, height: 600)
        UIGraphicsBeginImageContextWithOptions(size, false, 0.0)
        
        // Draw gradient background
        let context = UIGraphicsGetCurrentContext()!
        let colors = [UIColor.systemBlue.cgColor, UIColor.systemPurple.cgColor]
        let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors as CFArray, locations: nil)!
        context.drawLinearGradient(gradient, start: .zero, end: CGPoint(x: size.width, y: size.height), options: [])
        
        // Draw text
        let text = "Your Fit 👕"
        let attributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: 40, weight: .bold),
            .foregroundColor: UIColor.white
        ]
        let textSize = text.size(withAttributes: attributes)
        let textRect = CGRect(
            x: (size.width - textSize.width) / 2,
            y: (size.height - textSize.height) / 2,
            width: textSize.width,
            height: textSize.height
        )
        text.draw(in: textRect, withAttributes: attributes)
        
        let image = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()
        
        return image
    }
}

struct PreviewView: View {
    @EnvironmentObject var appState: AppState
    let image: UIImage
    @Binding var isPresented: Bool
    @Binding var capturedImage: UIImage?
    
    var body: some View {
        ZStack {
            Image(uiImage: image)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                HStack(spacing: 20) {
                    // Retake button
                    Button(action: {
                        capturedImage = nil
                    }) {
                        Text("Retake")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(.horizontal, 30)
                            .padding(.vertical, 15)
                            .background(
                                Capsule()
                                    .fill(Color.black.opacity(0.7))
                            )
                    }
                    
                    // Post button
                    Button(action: {
                        appState.postOutfit(image: image)
                        isPresented = false
                    }) {
                        Text("Post Fit 🔥")
                            .font(.headline)
                            .foregroundColor(.black)
                            .padding(.horizontal, 30)
                            .padding(.vertical, 15)
                            .background(
                                Capsule()
                                    .fill(Color.white)
                            )
                    }
                }
                .padding(.bottom, 40)
            }
        }
    }
}

// Image Picker for selecting from photo library
struct ImagePicker: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    @Environment(\.presentationMode) var presentationMode
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.sourceType = .photoLibrary
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let parent: ImagePicker
        
        init(_ parent: ImagePicker) {
            self.parent = parent
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let uiImage = info[.originalImage] as? UIImage {
                parent.image = uiImage
            }
            parent.presentationMode.wrappedValue.dismiss()
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}

#Preview {
    CameraView(isPresented: .constant(true))
        .environmentObject(AppState())
}
