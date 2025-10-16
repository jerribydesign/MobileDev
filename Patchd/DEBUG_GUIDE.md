# Camera Debug Guide

## Console Debug Messages

The iOS app now includes comprehensive debugging that matches your React component's detailed logging.

### 📹 Camera Setup Debug Messages

**Camera Initialization:**
```
📹 CAMERA DEBUG - Setting up camera input for position: back/front
📹 CAMERA DEBUG - Camera device found:
📹 CAMERA DEBUG - Device unique ID: [device-id]
📹 CAMERA DEBUG - Device model ID: [model-id]
📹 CAMERA DEBUG - Device localized name: [camera-name]
📹 CAMERA DEBUG - Device position: [0=back, 1=front]
📹 CAMERA DEBUG - Device has flash: true/false
📹 CAMERA DEBUG - Device has torch: true/false
```

**Camera Capabilities:**
```
📹 CAMERA DEBUG - Available formats: [count]
📹 CAMERA DEBUG - Active format dimensions: [width]x[height]
📹 CAMERA DEBUG - Active format frame rate range: [min] - [max]
📹 CAMERA DEBUG - Available photo codec types: [types]
📹 CAMERA DEBUG - Available photo pixel format types: [formats]
```

**Preview Layer Setup:**
```
📹 CAMERA DEBUG - Creating preview layer
📹 CAMERA DEBUG - Preview layer frame: [frame]
📹 CAMERA DEBUG - Preview layer video gravity: [gravity]
📹 CAMERA DEBUG - Screen bounds: [bounds]
📹 CAMERA DEBUG - Screen scale: [scale]
📹 CAMERA DEBUG - Screen native scale: [native-scale]
```

### 📸 Image Capture Debug Messages

**Capture Process:**
```
📸 CAPTURE DEBUG - Starting image capture
📸 CAPTURE DEBUG - Viewfinder dimensions: [width]x[height]
📸 CAPTURE DEBUG - Camera running: true/false
📸 CAPTURE DEBUG - Simulator: true/false
📸 CAPTURE DEBUG - Using scale factor: 3.0x
📸 CAPTURE DEBUG - Image captured successfully
📸 CAPTURE DEBUG - Original size: [size]
📸 CAPTURE DEBUG - Base64 length: [characters] characters
📸 CAPTURE DEBUG - Image added to collage
```

### 🔄 Camera Switching Debug Messages

**Camera Flip:**
```
📹 CAMERA DEBUG - Applied horizontal flip for front camera
📹 CAMERA DEBUG - Using back camera - no flip applied
📹 CAMERA DEBUG - Preview layer frame updated: [old] -> [new]
📹 CAMERA DEBUG - Applied horizontal flip
📹 CAMERA DEBUG - Removed horizontal flip
```

## Debug Panel Information

The app shows real-time debug information in the top-right corner:

- **Collage ID**: Current collage identifier
- **Images**: Number of captured images
- **Camera**: Front/Back camera position
- **Running**: Whether camera is active (Yes/No)
- **Simulator**: Whether running in simulator (Yes/No)
- **Status**: ✅ Ready / ❌ Not Ready

## Common Debug Scenarios

### ✅ Working Camera
```
📹 CAMERA DEBUG - Camera session started: true
📹 CAMERA DEBUG - Camera is now running: true
📸 CAPTURE DEBUG - Image captured successfully
Status: ✅ Ready
```

### ❌ Camera Issues
```
❌ CAMERA DEBUG - Camera not available for position: [position]
❌ CAMERA DEBUG - Camera setup error: [error]
📸 CAPTURE DEBUG - Camera not available, creating placeholder
Status: ❌ Not Ready
```

### 📱 Simulator Mode
```
📹 CAMERA DEBUG - Running in simulator - camera not available
📸 CAPTURE DEBUG - Simulator: true
📸 CAPTURE DEBUG - Camera not available, creating placeholder
Simulator: Yes
```

## Troubleshooting with Debug Info

1. **Check Camera Status**: Look for "Running: Yes" and "Status: ✅ Ready"
2. **Monitor Console**: Watch for detailed camera setup messages
3. **Test Camera Button**: Use the blue "Test Camera" button to trigger camera
4. **Check Permissions**: Look for permission granted/denied messages
5. **Verify Device**: Ensure "Simulator: No" for real camera testing

## Performance Monitoring

The debug messages help monitor:
- **Camera Resolution**: Native dimensions and aspect ratios
- **Frame Rates**: Active format frame rate ranges
- **Quality Settings**: Photo codec types and pixel formats
- **Screen Scaling**: Device pixel ratios and screen information
- **Memory Usage**: Base64 string lengths and image sizes

This comprehensive debugging matches your React component's detailed logging and helps identify any camera or capture issues! 🔍✨
