# Patchd - Camera Collage App

A native iOS app that allows you to create photo collages by dragging to capture specific areas of your camera view.

## Features

- **Drag to Capture**: Drag your finger across the screen to select and capture specific areas from your camera
- **Real-time Camera Preview**: See live camera feed while selecting areas to capture
- **High-Quality Capture**: 3x scale factor for crisp, detailed images
- **Smart Camera Handling**: Automatic front/back camera detection with proper mirroring
- **Advanced Image Processing**: Base64 encoding with 95% JPEG quality
- **Live Date/Time Display**: Shows current time and location information
- **Comprehensive Image Management**: Undo, clear, download, and share your collages
- **Camera Controls**: Flip between front and back camera with proper orientation
- **Debug Information**: Real-time camera status and capture debugging
- **Simulator Support**: Graceful fallback with placeholder images for testing

## How to Use

1. **Launch the app** and grant camera permissions when prompted
2. **Drag to capture**: Touch and drag across the screen to select an area to capture
   - **Live Camera Preview**: You'll see a live camera feed in the selected area while dragging
   - **See yourself**: The camera preview shows exactly what you're capturing
3. **Release to capture**: Let go to capture the selected area as an image
4. **Repeat**: Continue dragging to add more images to your collage
5. **Manage your collage**: Use the menu buttons to undo, restart, or share

## Menu Controls

- **Undo** (↶): Remove the last captured image
- **Restart** (↻): Clear all images and start over
- **Share** (↗): Export your collage as an image
- **Flip Camera** (🔄): Switch between front and back camera

## Technical Details

- Built with SwiftUI
- Uses AVFoundation for professional camera functionality
- Native iOS gestures for drag-to-capture
- Real-time camera preview with live video feed
- Automatic image compression and base64 encoding
- CameraManager class for centralized camera control
- Seamless camera switching between front and back

## Requirements

- iOS 15.0 or later
- Camera access permission
- Photo library access permission

## Installation

1. Open the project in Xcode
2. **Add camera permissions** (see PERMISSIONS_SETUP.md for detailed instructions)
3. Build and run on a physical device (camera features require a real device)
4. Grant camera permissions when prompted

### Quick Permission Setup:
- Add `NSCameraUsageDescription` with value: "This app needs camera access to capture photos for your collage."
- Add `NSPhotoLibraryUsageDescription` with value: "This app needs photo library access to save and share your collage images."

## Development

The app is structured with the following main components:

- `CollageCanvasView`: Main interface with drag-to-capture functionality
- `CameraView`: Camera preview using UIViewRepresentable
- `CameraManager`: Centralized camera control and photo capture
- `MenuBarView`: Control buttons for undo, restart, share, and camera flip
- `LiveDateTimeView`: Real-time date and time display
- `PastedImageView`: Individual image display in the collage
- `Models.swift`: Data structures for images and positions

## Notes

- The app works best on physical devices with cameras
- Camera permissions are required for full functionality
- Images are stored locally and can be shared via the iOS share sheet
