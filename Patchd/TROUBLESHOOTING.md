# Troubleshooting Guide

## Common Crash Issues & Solutions

### 1. iOS Simulator Crash (MOST COMMON)
**Problem**: App crashes with "No active and enabled video connection" error
**Solution**: 
- ✅ **FIXED**: App now detects simulator and uses placeholder mode
- The crash was happening because iOS Simulator doesn't have a real camera
- App now shows "📱 Simulator Mode" and uses placeholder images instead of crashing
- **To test camera features**: Run on a physical device instead of simulator

### 2. Camera Permission Issues
**Problem**: App crashes when trying to access camera on physical device
**Solution**: 
- Make sure you've added camera permissions in Xcode (see PERMISSIONS_SETUP.md)
- Check that you're running on a physical device (camera doesn't work in simulator)
- Go to Settings > Privacy & Security > Camera and enable for your app

### 2. Camera Not Starting
**Problem**: Camera preview shows "Starting Camera..." but never loads
**Solution**:
- Check the debug info in the top-right corner
- Look for "Running: No" - this means camera failed to start
- Try flipping the camera (front/back) using the flip button
- Restart the app

### 3. Preview Crashes
**Problem**: App crashes when dragging to show camera preview
**Solution**:
- The app now has fallback mode - it will show a placeholder instead of crashing
- Check console logs for camera setup errors
- Make sure you're on a physical device with camera

### 4. Build Errors
**Problem**: App won't build
**Solution**:
- Clean build folder (Product → Clean Build Folder)
- Make sure all permissions are added in Xcode
- Check that Info.plist doesn't have duplicates

## Debug Information

The app shows debug info in the top-right corner:
- **Collage ID**: Current collage identifier
- **Images**: Number of captured images
- **Camera**: Front/Back camera position
- **Running**: Whether camera is active (Yes/No)

## Test Mode

If camera fails completely, the app will:
1. Show a placeholder preview instead of crashing
2. Create colored placeholder images when capturing
3. Still allow you to build collages with placeholder images

## Console Logs

Look for these messages in Xcode console:
- "Setting up camera..." - Camera initialization started
- "Camera permission granted" - Permission was granted
- "Camera session started: true" - Camera is working
- "Camera not available" - Camera hardware issue
- "Camera setup error" - Configuration problem

## Quick Fixes

1. **Restart the app** - Often fixes permission issues
2. **Flip camera** - Try switching between front/back
3. **Check device** - Make sure you're on a real device, not simulator
4. **Grant permissions** - Go to device Settings and enable camera access
5. **Clean build** - Product → Clean Build Folder in Xcode

## Still Having Issues?

The app now has robust error handling:
- ✅ Won't crash if camera fails
- ✅ Shows placeholder images instead of crashing
- ✅ Provides debug information
- ✅ Works even without camera permissions (with placeholders)

If you're still experiencing crashes, check the Xcode console for specific error messages and let me know what you see!
