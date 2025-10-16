# Camera Not Working? Here's How to Fix It!

## 🔧 Quick Fix Steps

### 1. **Check if you're on a real device**
- The camera doesn't work in the iOS Simulator
- You need to run on a physical iPhone/iPad

### 2. **Add Camera Permissions**
In Xcode:
1. Select your project in the navigator
2. Go to "Info" tab
3. Add these entries:
   - **Key**: `NSCameraUsageDescription`
   - **Value**: `This app needs camera access to capture photos for your collage`
   - **Key**: `NSPhotoLibraryUsageDescription` 
   - **Value**: `This app needs photo library access to save your collage`

### 3. **Test the Camera**
1. Tap the blue "Test Camera" button
2. Watch the console output for debug messages
3. Look for these success messages:
   ```
   ✅ CAMERA DEBUG - Permission granted!
   ✅ CAMERA DEBUG - Camera session started: true
   ✅ TESTING CAMERA - Camera is working!
   ```

### 4. **Check Console Output**
Look for these error messages:
- `❌ CAMERA DEBUG - Permission denied`
- `❌ CAMERA DEBUG - Camera session failed to start!`
- `❌ TESTING CAMERA - Camera is NOT working!`

## 🚨 Common Issues & Solutions

### Issue: "Permission denied"
**Solution**: 
1. Go to iPhone Settings > Privacy & Security > Camera
2. Find your app and enable camera access
3. Restart the app

### Issue: "Camera session failed to start"
**Solution**:
1. Make sure you're on a real device (not simulator)
2. Check that no other app is using the camera
3. Restart the app

### Issue: "Camera not available"
**Solution**:
1. Check device has a camera
2. Make sure camera isn't blocked by restrictions
3. Try flipping between front/back camera

## 📱 Testing Steps

1. **Run on Real Device**: Build and run on iPhone/iPad
2. **Grant Permissions**: Allow camera access when prompted
3. **Tap Test Camera**: Use the blue test button
4. **Check Debug Panel**: Look at the status in top-right corner
5. **Try Drag Capture**: Drag on screen to test camera preview

## 🔍 Debug Information

The app shows real-time status in the top-right corner:
- **Running**: Yes/No (camera active)
- **Simulator**: Yes/No (should be No on real device)
- **Status**: ✅ Ready / ❌ Not Ready

## 📞 Still Not Working?

1. **Check Console**: Look for detailed error messages
2. **Try Different Device**: Test on another iPhone/iPad
3. **Restart App**: Force close and reopen
4. **Check iOS Version**: Make sure you're on iOS 13+

The camera should work perfectly once permissions are set up correctly! 📸✨
