//
//  CameraView.swift
//  Patchd
//
//  Created by Jericho Sanchez on 10/7/25.
//

import SwiftUI
import AVFoundation

struct CameraView: UIViewRepresentable {
    let captureSession: AVCaptureSession
    @Binding var isCapturing: Bool
    let shouldFlipHorizontally: Bool
    
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .black
        
        let previewLayer = AVCaptureVideoPreviewLayer(session: captureSession)
        previewLayer.videoGravity = .resizeAspectFill
        previewLayer.frame = view.bounds
        
        // Log preview layer setup
        print("📹 CAMERA DEBUG - Creating preview layer")
        print("📹 CAMERA DEBUG - Preview layer frame: \(previewLayer.frame)")
        print("📹 CAMERA DEBUG - Preview layer video gravity: \(previewLayer.videoGravity.rawValue)")
        
        // Apply horizontal flip for front camera
        if shouldFlipHorizontally {
            previewLayer.transform = CATransform3DMakeScale(-1, 1, 1)
            print("📹 CAMERA DEBUG - Applied horizontal flip for front camera")
        } else {
            print("📹 CAMERA DEBUG - Using back camera - no flip applied")
        }
        
        view.layer.addSublayer(previewLayer)
        
        // Log device pixel ratio and screen info
        let screen = UIScreen.main
        print("📹 CAMERA DEBUG - Screen bounds: \(screen.bounds)")
        print("📹 CAMERA DEBUG - Screen scale: \(screen.scale)")
        print("📹 CAMERA DEBUG - Screen native scale: \(screen.nativeScale)")
        
        // Start the capture session
        DispatchQueue.global(qos: .background).async {
            if !captureSession.isRunning {
                print("📹 CAMERA DEBUG - Starting capture session")
                captureSession.startRunning()
                print("📹 CAMERA DEBUG - Capture session running: \(captureSession.isRunning)")
            }
        }
        
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {
        // Update the preview layer frame when the view bounds change
        if let previewLayer = uiView.layer.sublayers?.first as? AVCaptureVideoPreviewLayer {
            let oldFrame = previewLayer.frame
            previewLayer.frame = uiView.bounds
            
            // Log frame changes
            if oldFrame != uiView.bounds {
                print("📹 CAMERA DEBUG - Preview layer frame updated: \(oldFrame) -> \(uiView.bounds)")
            }
            
            // Update flip state if needed
            if shouldFlipHorizontally {
                previewLayer.transform = CATransform3DMakeScale(-1, 1, 1)
                print("📹 CAMERA DEBUG - Applied horizontal flip")
            } else {
                previewLayer.transform = CATransform3DIdentity
                print("📹 CAMERA DEBUG - Removed horizontal flip")
            }
            
            // Log current preview layer state
            print("📹 CAMERA DEBUG - Preview layer current state:")
            print("📹 CAMERA DEBUG - Frame: \(previewLayer.frame)")
            print("📹 CAMERA DEBUG - Transform: \(previewLayer.transform)")
            print("📹 CAMERA DEBUG - Video gravity: \(previewLayer.videoGravity.rawValue)")
        }
    }
}

// Camera Manager to handle camera setup and control
class CameraManager: ObservableObject {
    let captureSession = AVCaptureSession()
    let photoOutput = AVCapturePhotoOutput()
    @Published var isRunning = false
    @Published var currentPosition: AVCaptureDevice.Position = .back
    
    init() {
        setupCamera()
    }
    
    public func setupCamera() {
        print("🔧 CAMERA DEBUG - Setting up camera...")
        
        // Check if running in simulator
        #if targetEnvironment(simulator)
        print("🔧 CAMERA DEBUG - Running in simulator - camera not available")
        DispatchQueue.main.async {
            self.isRunning = false
        }
        return
        #endif
        
        // Check if we already have permission
        let authStatus = AVCaptureDevice.authorizationStatus(for: .video)
        print("🔧 CAMERA DEBUG - Authorization status: \(authStatus.rawValue)")
        
        switch authStatus {
        case .authorized:
            print("✅ CAMERA DEBUG - Permission already granted, setting up camera")
            setupCameraInput()
        case .notDetermined:
            print("🔧 CAMERA DEBUG - Requesting camera permission...")
            AVCaptureDevice.requestAccess(for: .video) { granted in
                DispatchQueue.main.async {
                    if granted {
                        print("✅ CAMERA DEBUG - Permission granted!")
                        self.setupCameraInput()
                    } else {
                        print("❌ CAMERA DEBUG - Permission denied")
                        self.isRunning = false
                    }
                }
            }
        case .denied:
            print("❌ CAMERA DEBUG - Permission denied by user")
            DispatchQueue.main.async {
                self.isRunning = false
            }
        case .restricted:
            print("❌ CAMERA DEBUG - Camera access restricted")
            DispatchQueue.main.async {
                self.isRunning = false
            }
        @unknown default:
            print("❌ CAMERA DEBUG - Unknown authorization status")
            DispatchQueue.main.async {
                self.isRunning = false
            }
        }
    }
    
    private func setupCameraInput() {
        print("📹 CAMERA DEBUG - Setting up camera input for position: \(currentPosition == .back ? "back" : "front")")
        
        captureSession.beginConfiguration()
        captureSession.sessionPreset = .photo
        
        // Remove existing inputs
        captureSession.inputs.forEach { captureSession.removeInput($0) }
        
        guard let camera = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: currentPosition) else {
            print("❌ CAMERA DEBUG - Camera not available for position: \(currentPosition)")
            captureSession.commitConfiguration()
            return
        }
        
        // Log detailed camera information
        print("📹 CAMERA DEBUG - Camera device found:")
        print("📹 CAMERA DEBUG - Device unique ID: \(camera.uniqueID)")
        print("📹 CAMERA DEBUG - Device model ID: \(camera.modelID)")
        print("📹 CAMERA DEBUG - Device localized name: \(camera.localizedName)")
        print("📹 CAMERA DEBUG - Device position: \(camera.position.rawValue)")
        print("📹 CAMERA DEBUG - Device has flash: \(camera.hasFlash)")
        print("📹 CAMERA DEBUG - Device has torch: \(camera.hasTorch)")
        
        // Log supported formats and resolutions
        let formats = camera.formats
        print("📹 CAMERA DEBUG - Available formats: \(formats.count)")
        
        let activeFormat = camera.activeFormat
        let dimensions = CMVideoFormatDescriptionGetDimensions(activeFormat.formatDescription)
        print("📹 CAMERA DEBUG - Active format dimensions: \(Int(dimensions.width))x\(Int(dimensions.height))")
        print("📹 CAMERA DEBUG - Active format frame rate range: \(camera.activeVideoMinFrameDuration) - \(camera.activeVideoMaxFrameDuration)")
        
        do {
            let input = try AVCaptureDeviceInput(device: camera)
            if captureSession.canAddInput(input) {
                captureSession.addInput(input)
                print("✅ CAMERA DEBUG - Camera input added successfully")
            } else {
                print("❌ CAMERA DEBUG - Cannot add camera input")
            }
            
            if captureSession.canAddOutput(photoOutput) {
                captureSession.addOutput(photoOutput)
                print("✅ CAMERA DEBUG - Photo output added successfully")
                
                // Log photo output capabilities
                print("📹 CAMERA DEBUG - Available photo codec types: \(photoOutput.availablePhotoCodecTypes)")
                print("📹 CAMERA DEBUG - Available photo pixel format types: \(photoOutput.availablePhotoPixelFormatTypes)")
            } else {
                print("❌ CAMERA DEBUG - Cannot add photo output")
            }
            
            captureSession.commitConfiguration()
            print("✅ CAMERA DEBUG - Camera session configured")
            
            DispatchQueue.global(qos: .background).async {
                if !self.captureSession.isRunning {
                    print("📹 CAMERA DEBUG - Starting camera session...")
                    self.captureSession.startRunning()
                    
                    // Wait a moment for the session to start
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        print("📹 CAMERA DEBUG - Camera session started: \(self.captureSession.isRunning)")
                        self.isRunning = self.captureSession.isRunning
                        print("📹 CAMERA DEBUG - Camera is now running: \(self.isRunning)")
                        
                        if !self.isRunning {
                            print("❌ CAMERA DEBUG - Camera session failed to start!")
                        }
                    }
                } else {
                    print("📹 CAMERA DEBUG - Camera session already running")
                    DispatchQueue.main.async {
                        self.isRunning = true
                        print("📹 CAMERA DEBUG - Camera is now running: \(self.isRunning)")
                    }
                }
            }
            
        } catch {
            print("❌ CAMERA DEBUG - Camera setup error: \(error)")
            captureSession.commitConfiguration()
        }
    }
    
    func flipCamera() {
        currentPosition = currentPosition == .back ? .front : .back
        setupCamera()
    }
    
    func capturePhoto(completion: @escaping (UIImage?) -> Void) {
        print("📸 CameraManager: Starting photo capture")
        
        // Create high-quality photo settings
        var settings: AVCapturePhotoSettings
        
        // Enable high-resolution capture if available
        if photoOutput.availablePhotoCodecTypes.contains(.jpeg) {
            // Use the correct method to set format
            settings = AVCapturePhotoSettings(format: [AVVideoCodecKey: AVVideoCodecType.jpeg])
        } else {
            settings = AVCapturePhotoSettings()
        }
        
        // Enable flash if available
        if let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: currentPosition),
           device.hasFlash {
            settings.flashMode = .auto
        }
        
        print("📸 CameraManager: Photo settings configured")
        photoOutput.capturePhoto(with: settings, delegate: PhotoCaptureDelegate(completion: completion))
    }
}

class PhotoCaptureDelegate: NSObject, AVCapturePhotoCaptureDelegate {
    private let completion: (UIImage?) -> Void
    
    init(completion: @escaping (UIImage?) -> Void) {
        self.completion = completion
    }
    
    func photoOutput(_ output: AVCapturePhotoOutput, didFinishProcessingPhoto photo: AVCapturePhoto, error: Error?) {
        if let error = error {
            print("Photo capture error: \(error)")
            completion(nil)
            return
        }
        
        guard let imageData = photo.fileDataRepresentation(),
              let image = UIImage(data: imageData) else {
            completion(nil)
            return
        }
        
        completion(image)
    }
}


