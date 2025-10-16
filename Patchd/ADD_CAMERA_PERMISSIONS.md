# 📱 Adding Camera Permissions in Xcode

## 🔧 **Step-by-Step Instructions**

Since we removed the manual Info.plist file, you need to add camera permissions through Xcode's project settings:

### 1. **Open Xcode Project Settings**
1. Open `Patchd.xcodeproj` in Xcode
2. Select the **Patchd** project in the navigator (top-level item)
3. Select the **Patchd** target (under TARGETS)
4. Go to the **Info** tab

### 2. **Add Camera Permissions**
In the Info tab, add these two entries:

#### **NSCameraUsageDescription**
- **Key**: `NSCameraUsageDescription`
- **Type**: `String`
- **Value**: `This app needs camera access to capture photos for your collage`

#### **NSPhotoLibraryUsageDescription**
- **Key**: `NSPhotoLibraryUsageDescription`
- **Type**: `String`
- **Value**: `This app needs photo library access to save your collage`

### 3. **How to Add Each Entry**
1. Click the **"+"** button next to any existing entry
2. Type the **Key** name exactly as shown above
3. Set **Type** to `String`
4. Enter the **Value** text exactly as shown above
5. Press **Enter** to confirm

### 4. **Verify the Settings**
You should see both entries in your Info tab:
```
NSCameraUsageDescription: This app needs camera access to capture photos for your collage
NSPhotoLibraryUsageDescription: This app needs photo library access to save your collage
```

## ✅ **Alternative Method: Using Build Settings**

If the Info tab method doesn't work, you can also add these through Build Settings:

1. Go to **Build Settings** tab
2. Search for "Info.plist"
3. Find **"Info.plist Values"** section
4. Add the same keys and values there

## 🧪 **Test the Fix**

After adding the permissions:

1. **Clean Build Folder**: Product → Clean Build Folder
2. **Build the Project**: Cmd+B
3. **Run on Simulator**: The app should now build without errors
4. **Test on Real Device**: Camera permissions will be requested when you first use the camera

## 📱 **Expected Behavior**

When you run the app on a real device:
1. App launches successfully
2. When you first try to use the camera, iOS will show a permission dialog
3. The dialog will display your custom message: "This app needs camera access to capture photos for your collage"
4. User can grant or deny permission

## 🚨 **Troubleshooting**

### If you still get build errors:
1. **Clean Build Folder**: Product → Clean Build Folder
2. **Delete Derived Data**: 
   - Go to Xcode → Preferences → Locations
   - Click the arrow next to "Derived Data" path
   - Delete the Patchd folder
3. **Restart Xcode**
4. **Build again**

### If permissions don't appear:
1. Make sure you're testing on a **real device** (not simulator)
2. Check that the keys are spelled exactly as shown
3. Verify the values are not empty
4. Try deleting and re-adding the app to the device

## 🎯 **Next Steps After Fixing**

Once the build works:
1. **Test on Real Device**: Verify camera permissions work
2. **Archive for TestFlight**: Product → Archive
3. **Upload to App Store Connect**: Distribute App → App Store Connect
4. **Set up TestFlight**: Add testers and start beta testing

The camera permissions are essential for TestFlight since testers need to grant camera access to test the app's main functionality! 📸✨
