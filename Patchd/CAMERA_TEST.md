# Camera Test Guide

## Quick Camera Test

### 1. **Run on Physical Device** (Required for camera)
- Camera doesn't work in iOS Simulator
- Connect your iPhone/iPad to Xcode
- Select your device as the run destination

### 2. **Check Debug Info**
Look at the top-right corner for:
- **Simulator**: Should show "No" on physical device
- **Running**: Should show "Yes" when camera is ready
- **Status**: Should show "✅ Ready" when working

### 3. **Test Camera Button**
- Look for the blue "Test Camera" button at the bottom
- Tap it to automatically test the camera
- It will:
  - Request camera permission
  - Show a test camera preview
  - Auto-capture a test image
  - Add it to your collage

### 4. **Manual Test**
- Drag anywhere on the screen
- You should see a live camera preview
- Release to capture the image
- Image should appear in your collage

## Troubleshooting

### If Camera Still Not Working:

1. **Check Permissions**
   - Go to iPhone Settings > Privacy & Security > Camera
   - Make sure "Patchd" is enabled

2. **Check Debug Info**
   - "Running: No" = Camera not started
   - "Status: ❌ Not Ready" = Camera failed
   - Look for error messages in Xcode console

3. **Try Test Button**
   - Tap "Test Camera" button
   - Watch console for permission messages
   - Should see "✅ Camera permission granted!"

4. **Restart App**
   - Force close the app
   - Rebuild and run
   - Check permissions again

## Expected Behavior

✅ **Working Camera:**
- Debug shows "Running: Yes"
- Debug shows "Status: ✅ Ready"
- Drag shows live camera preview
- Capture creates real photos

❌ **Not Working:**
- Debug shows "Running: No"
- Debug shows "Status: ❌ Not Ready"
- Drag shows placeholder or black screen
- Capture creates placeholder images

## Console Messages to Look For

**Good Messages:**
- "Running on physical device - camera available"
- "✅ Camera permission granted!"
- "Camera session started: true"
- "Camera is now running: true"

**Bad Messages:**
- "Running in simulator - camera not available"
- "❌ Camera permission denied"
- "Camera not available"
- "Camera setup error"

The app should now work perfectly on a physical device! 📸✨
