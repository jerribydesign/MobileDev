# Camera Permissions Setup

To complete the app setup, you need to add camera permissions to your Xcode project:

## Steps to Add Camera Permissions:

1. **Open your project in Xcode**
2. **Select your project** in the navigator (the top-level "Patchd" item)
3. **Select the "Patchd" target** in the main editor
4. **Go to the "Info" tab**
5. **Add the following entries** to the "Custom iOS Target Properties" section:

### Required Permissions:

- **Key**: `NSCameraUsageDescription`
- **Type**: String
- **Value**: `This app needs camera access to capture photos for your collage.`

- **Key**: `NSPhotoLibraryUsageDescription`  
- **Type**: String
- **Value**: `This app needs photo library access to save and share your collage images.`

- **Key**: `NSMicrophoneUsageDescription`
- **Type**: String  
- **Value**: `This app may need microphone access for video recording features.`

## Alternative Method (if Info tab doesn't show):

1. **Right-click on your project** in the navigator
2. **Select "Add Files to 'Patchd'"**
3. **Create a new Info.plist file** with the permissions above

## After Adding Permissions:

1. **Clean your build folder** (Product → Clean Build Folder)
2. **Build and run** the project
3. **Grant camera permissions** when prompted on the device

The app should now build and run successfully! 📸✨
