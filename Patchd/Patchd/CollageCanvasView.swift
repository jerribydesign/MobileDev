//
//  CollageCanvasView.swift
//  Patchd
//
//  Created by Jericho Sanchez on 10/7/25.
//

import SwiftUI
import AVFoundation
import Photos

struct CollageCanvasView: View {
    @State private var images: [CollageImage] = []
    @State private var isDragging = false
    @State private var isCameraVisible = false
    @State private var dragStart: Point?
    @State private var dragEnd: Point?
    @State private var viewfinderRect = ViewfinderRect(left: 0, top: 0, width: 0, height: 0)
    @State private var isCapturing = false
    @State private var currentCollageId = "collage1"
    @State private var isLoading = false
    
    @StateObject private var cameraManager = CameraManager()
    @State private var showCameraError = false
    @State private var isSimulator = false
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Main canvas
                Color.white
                    .ignoresSafeArea()
                
                // Images
                ForEach(images) { image in
                    PastedImageView(image: image)
                }
                
                // Viewfinder overlay
                if isDragging {
                    Rectangle()
                        .stroke(Color.black.opacity(0.5), lineWidth: 2)
                        .frame(width: viewfinderRect.width, height: viewfinderRect.height)
                        .position(
                            x: viewfinderRect.left + viewfinderRect.width / 2,
                            y: viewfinderRect.top + viewfinderRect.height / 2
                        )
                }
                
                // Camera preview
                if isCameraVisible && isDragging {
                    ZStack {
                        // Camera preview with error handling
                        if cameraManager.isRunning {
                            CameraView(
                                captureSession: cameraManager.captureSession,
                                isCapturing: $isCapturing,
                                shouldFlipHorizontally: cameraManager.currentPosition == .front
                            )
                            .frame(width: viewfinderRect.width, height: viewfinderRect.height)
                            .clipped()
                            .cornerRadius(8)
                        } else {
                            // Fallback when camera is not available
                            Rectangle()
                                .fill(Color.black.opacity(0.8))
                                .frame(width: viewfinderRect.width, height: viewfinderRect.height)
                                .cornerRadius(8)
                                .overlay(
                                    VStack {
                                        Image(systemName: "camera.fill")
                                            .font(.title)
                                            .foregroundColor(.white)
                                        Text("Camera Preview")
                                            .font(.caption)
                                            .foregroundColor(.white)
                                    }
                                )
                        }
                        
                        // Loading indicator if camera is not ready
                        if !cameraManager.isRunning {
                            VStack {
                                ProgressView()
                                    .scaleEffect(0.8)
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                Text("Starting Camera...")
                                    .font(.caption)
                                    .foregroundColor(.white)
                            }
                            .frame(width: viewfinderRect.width, height: viewfinderRect.height)
                            .background(Color.black.opacity(0.7))
                            .cornerRadius(8)
                        }
                    }
                    .position(
                        x: viewfinderRect.left + viewfinderRect.width / 2,
                        y: viewfinderRect.top + viewfinderRect.height / 2
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.white, lineWidth: 2)
                    )
                }
                
                // Instructions
                if images.isEmpty && !isDragging && !isLoading {
                    VStack(spacing: 12) {
                        Image(systemName: "plus.circle")
                            .font(.system(size: 24))
                            .foregroundColor(.gray)
                        Text("Drag to capture")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.gray)
                        
                        if isSimulator {
                            VStack(spacing: 4) {
                                Text("📱 Simulator Mode")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.orange)
                                Text("Camera not available in simulator")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                                Text("Use placeholder images for testing")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                            }
                            .padding(12)
                            .background(Color.black.opacity(0.1))
                            .cornerRadius(8)
                        }
                    }
                }
                
                // Loading indicator
                if isLoading {
                    VStack(spacing: 16) {
                        ProgressView()
                            .scaleEffect(1.5)
                        Text("Loading collage...")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.black)
                    }
                    .padding(40)
                    .background(Color.white.opacity(0.9))
                    .cornerRadius(12)
                }
                
                // Live DateTime
                VStack {
                    HStack {
                        Spacer()
                        LiveDateTimeView()
                    }
                    Spacer()
                }
                .padding(.top, 50)
                .padding(.trailing, 20)
                
                // Menu Bar
                VStack {
                    Spacer()
                    MenuBarView(
                        onUndo: handleUndo,
                        onRestart: handleRestart,
                        onShare: handleShare,
                        onDownload: handleDownload,
                        onFlipCamera: handleFlipCamera,
                        onClearCanvas: handleClearCanvas
                    )
                }
                
                // Auto-save indicator
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        VStack(spacing: 8) {
                            Text("Auto-saving enabled")
                                .font(.system(size: 12))
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.black.opacity(0.7))
                                .cornerRadius(12)
                            
                            // Test camera button
                            if !isSimulator {
                                Button("Test Camera") {
                                    testCamera()
                                }
                                .font(.system(size: 12))
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.blue.opacity(0.8))
                                .cornerRadius(12)
                            }
                        }
                        .padding(.bottom, 100)
                        Spacer()
                    }
                }
                
                // Debug info
                VStack {
                    HStack {
                        Spacer()
                        VStack(alignment: .trailing, spacing: 4) {
                            Text("Collage ID: \(currentCollageId)")
                            Text("Images: \(images.count)")
                            Text("Camera: \(cameraManager.currentPosition == .back ? "Back" : "Front")")
                            Text("Running: \(cameraManager.isRunning ? "Yes" : "No")")
                            Text("Simulator: \(isSimulator ? "Yes" : "No")")
                            Text("Status: \(cameraManager.isRunning ? "✅ Ready" : "❌ Not Ready")")
                                .foregroundColor(cameraManager.isRunning ? .green : .red)
                        }
                        .font(.system(size: 10))
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Color.black.opacity(0.7))
                        .cornerRadius(6)
                    }
                    Spacer()
                }
                .padding(.top, 100)
                .padding(.trailing, 20)
            }
            .onAppear {
                loadCollageImages()
                checkSimulator()
                requestCameraPermission()
            }
            .gesture(
                DragGesture(minimumDistance: 10)
                    .onChanged { value in
                        if !isDragging {
                            isDragging = true
                            isCameraVisible = true
                            dragStart = Point(x: value.startLocation.x, y: value.startLocation.y)
                        }
                        
                        dragEnd = Point(x: value.location.x, y: value.location.y)
                        
                        if let start = dragStart {
                            let left = min(start.x, value.location.x)
                            let top = min(start.y, value.location.y)
                            let width = abs(value.location.x - start.x)
                            let height = abs(value.location.y - start.y)
                            
                            viewfinderRect = ViewfinderRect(
                                left: left,
                                top: top,
                                width: width,
                                height: height
                            )
                        }
                    }
                    .onEnded { value in
                        if let start = dragStart, let end = dragEnd {
                            let width = abs(end.x - start.x)
                            let height = abs(end.y - start.y)
                            
                            // Only capture if the selection area is large enough
                            if width > 50 && height > 50 {
                                captureImage(start: start, end: end)
                            }
                        }
                        
                        isDragging = false
                        isCameraVisible = false
                        dragStart = nil
                        dragEnd = nil
                    }
            )
        }
    }
    
    
    private func loadCollageImages() {
        // For now, we'll start with empty images
        // In a real app, you'd load from Core Data or a backend
        isLoading = false
    }
    
    private func checkSimulator() {
        #if targetEnvironment(simulator)
        isSimulator = true
        print("Running in iOS Simulator - camera features disabled")
        #else
        isSimulator = false
        print("Running on physical device - camera available")
        #endif
    }
    
    private func requestCameraPermission() {
        #if !targetEnvironment(simulator)
        print("Requesting camera permission...")
        AVCaptureDevice.requestAccess(for: .video) { granted in
            DispatchQueue.main.async {
                if granted {
                    print("✅ Camera permission granted!")
                } else {
                    print("❌ Camera permission denied")
                }
            }
        }
        #endif
    }
    
    private func testCamera() {
        print("🔧 TESTING CAMERA - Starting camera test...")
        
        // Check current camera status
        print("🔧 TESTING CAMERA - Current status:")
        print("🔧 TESTING CAMERA - isRunning: \(cameraManager.isRunning)")
        print("🔧 TESTING CAMERA - isSimulator: \(isSimulator)")
        print("🔧 TESTING CAMERA - currentPosition: \(cameraManager.currentPosition == .back ? "back" : "front")")
        
        // Force camera permission request
        requestCameraPermission()
        
        // Force camera setup
        print("🔧 TESTING CAMERA - Forcing camera setup...")
        cameraManager.setupCamera()
        
        // Wait a moment and check status again
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            print("🔧 TESTING CAMERA - After setup:")
            print("🔧 TESTING CAMERA - isRunning: \(self.cameraManager.isRunning)")
            
            if self.cameraManager.isRunning {
                print("✅ TESTING CAMERA - Camera is working!")
                
                // Show a test drag area
                let testStart = Point(x: 100, y: 100)
                let testEnd = Point(x: 200, y: 200)
                
                self.isDragging = true
                self.isCameraVisible = true
                self.dragStart = testStart
                self.dragEnd = testEnd
                self.viewfinderRect = ViewfinderRect(
                    left: 100,
                    top: 100,
                    width: 100,
                    height: 100
                )
                
                // Auto-capture after 2 seconds
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    self.captureImage(start: testStart, end: testEnd)
                    self.isDragging = false
                    self.isCameraVisible = false
                }
            } else {
                print("❌ TESTING CAMERA - Camera is NOT working!")
                print("❌ TESTING CAMERA - Check console for error messages")
            }
        }
    }
    
    private func captureImage(start: Point, end: Point) {
        guard !isCapturing else { return }
        isCapturing = true
        
        let width = abs(end.x - start.x)
        let height = abs(end.y - start.y)
        
        print("📸 CAPTURE DEBUG - Starting image capture")
        print("📸 CAPTURE DEBUG - Viewfinder dimensions: \(width)x\(height)")
        print("📸 CAPTURE DEBUG - Camera running: \(cameraManager.isRunning)")
        print("📸 CAPTURE DEBUG - Simulator: \(isSimulator)")
        
        // If camera is not running, create a placeholder image
        if !cameraManager.isRunning || isSimulator {
            print("📸 CAPTURE DEBUG - Camera not available, creating placeholder")
            let placeholderImage = createPlaceholderImage(width: width, height: height)
            let newImage = CollageImage(
                id: UUID().uuidString,
                src: placeholderImage,
                position: ImagePosition(
                    x: min(start.x, end.x),
                    y: min(start.y, end.y)
                ),
                size: ImageSize(width: width, height: height)
            )
            images.append(newImage)
            isCapturing = false
            return
        }
        
        // Use high-quality capture with proper scaling
        let scaleFactor: Double = 3.0 // High resolution for mobile
        print("📸 CAPTURE DEBUG - Using scale factor: \(scaleFactor)x")
        
        cameraManager.capturePhoto { image in
            DispatchQueue.main.async {
                if let capturedImage = image {
                    print("📸 CAPTURE DEBUG - Image captured successfully")
                    print("📸 CAPTURE DEBUG - Original size: \(capturedImage.size)")
                    
                    // Create high-quality base64 with minimal compression
                    let imageQuality: CGFloat = 0.95 // 95% quality
                    let imageData = capturedImage.jpegData(compressionQuality: imageQuality)
                    let base64String = imageData?.base64EncodedString() ?? ""
                    
                    print("📸 CAPTURE DEBUG - Base64 length: \(base64String.count) characters")
                    
                    let newImage = CollageImage(
                        id: UUID().uuidString,
                        src: base64String,
                        position: ImagePosition(
                            x: min(start.x, end.x),
                            y: min(start.y, end.y)
                        ),
                        size: ImageSize(width: width, height: height)
                    )
                    
                    print("📸 CAPTURE DEBUG - Image added to collage")
                    self.images.append(newImage)
                } else {
                    print("📸 CAPTURE DEBUG - Failed to capture image, creating placeholder")
                    let placeholderImage = self.createPlaceholderImage(width: width, height: height)
                    let newImage = CollageImage(
                        id: UUID().uuidString,
                        src: placeholderImage,
                        position: ImagePosition(
                            x: min(start.x, end.x),
                            y: min(start.y, end.y)
                        ),
                        size: ImageSize(width: width, height: height)
                    )
                    self.images.append(newImage)
                }
                self.isCapturing = false
            }
        }
    }
    
    private func createPlaceholderImage(width: Double, height: Double) -> String {
        // Create a simple colored rectangle as placeholder
        let renderer = ImageRenderer(content: 
            Rectangle()
                .fill(LinearGradient(
                    colors: [.blue, .purple],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .frame(width: width, height: height)
                .overlay(
                    VStack {
                        Image(systemName: "camera.fill")
                            .font(.title)
                            .foregroundColor(.white)
                        Text("Camera Preview")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                )
        )
        
        if let uiImage = renderer.uiImage {
            return uiImage.toBase64() ?? ""
        }
        
        return ""
    }
    
    // Create high-resolution canvas for export
    private func createHighResCanvas(completion: @escaping (UIImage?) -> Void) {
        let scale: CGFloat = 3.0 // High resolution for mobile
        
        print("📸 Creating high-res canvas with \(images.count) images at \(scale)x scale")
        
        let renderer = ImageRenderer(content: HighResCanvasView(images: images))
        renderer.scale = scale
        
        if let uiImage = renderer.uiImage {
            print("✅ High-res canvas created: \(uiImage.size)")
            completion(uiImage)
        } else {
            print("❌ Failed to create high-res canvas")
            completion(nil)
        }
    }
    
    private func canvasToUIImage(_ canvas: UIImage) -> UIImage? {
        return canvas
    }
    
    private func handleUndo() {
        if !images.isEmpty {
            images.removeLast()
        }
    }
    
    private func handleRestart() {
        images.removeAll()
    }
    
    private func handleClearCanvas() {
        print("🧹 Canvas: Clearing all images")
        images.removeAll()
    }
    
    private func handleDownload() {
        print("📥 Canvas: Starting download")
        if images.isEmpty {
            print("❌ Canvas: No images to download")
            return
        }
        
        // Create high-resolution composite image
        createHighResCanvas { canvas in
            guard let canvas = canvas else {
                print("❌ Canvas: Failed to create canvas for download")
                return
            }
            
            // Convert to image and save to photos
            if let uiImage = self.canvasToUIImage(canvas) {
                UIImageWriteToSavedPhotosAlbum(uiImage, nil, nil, nil)
                print("✅ Canvas: Image saved to photos")
            }
        }
    }
    
    private func handleShare() {
        guard !images.isEmpty else { return }
        
        // Create a composite image
        let renderer = ImageRenderer(content: CollageShareView(images: images))
        if let uiImage = renderer.uiImage {
            let activityVC = UIActivityViewController(activityItems: [uiImage], applicationActivities: nil)
            
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = windowScene.windows.first {
                window.rootViewController?.present(activityVC, animated: true)
            }
        }
    }
    
    private func handleFlipCamera() {
        cameraManager.flipCamera()
    }
}

struct CollageShareView: View {
    let images: [CollageImage]
    
    var body: some View {
        ZStack {
            Color.white
            
            ForEach(images) { image in
                if let data = Data(base64Encoded: image.src),
                   let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: image.size.width, height: image.size.height)
                        .position(x: image.position.x, y: image.position.y)
                }
            }
            
            LiveDateTimeView()
                .position(x: 200, y: 30)
        }
    }
}


// Camera Preview View for live camera feed
struct CameraPreviewView: UIViewRepresentable {
    let captureSession: AVCaptureSession
    
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .black
        
        let previewLayer = AVCaptureVideoPreviewLayer(session: captureSession)
        previewLayer.videoGravity = .resizeAspectFill
        previewLayer.frame = view.bounds
        view.layer.addSublayer(previewLayer)
        
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {
        // Update the preview layer frame when the view bounds change
        if let previewLayer = uiView.layer.sublayers?.first as? AVCaptureVideoPreviewLayer {
            previewLayer.frame = uiView.bounds
        }
    }
}

// High-resolution canvas view for export
struct HighResCanvasView: View {
    let images: [CollageImage]
    
    var body: some View {
        ZStack {
            Color.white
            
            ForEach(images) { image in
                PastedImageView(image: image)
            }
        }
    }
}

extension UIImage {
    func toBase64() -> String? {
        guard let imageData = self.jpegData(compressionQuality: 0.8) else { return nil }
        return imageData.base64EncodedString()
    }
}
