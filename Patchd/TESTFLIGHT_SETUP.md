# TestFlight Setup Guide for Patchd

## 🚀 **What is TestFlight?**

TestFlight is Apple's beta testing platform that allows you to:
- Distribute your app to up to 10,000 external testers
- Get feedback before App Store release
- Test on real devices with real camera functionality
- Collect crash reports and analytics

## 📋 **Prerequisites**

Before setting up TestFlight, you need:

1. **Apple Developer Account** ($99/year)
2. **App Store Connect access**
3. **App ready for distribution** (signed and archived)
4. **App Store metadata** (description, screenshots, etc.)

## 🔧 **Step-by-Step Setup**

### 1. **Prepare Your App for Distribution**

#### A. Update App Version
In Xcode:
1. Select your project
2. Go to "General" tab
3. Update "Version" (e.g., 1.0) and "Build" (e.g., 1)
4. Set "Deployment Target" to iOS 13.0 or higher

#### B. Add App Icons
1. Go to `Assets.xcassets`
2. Add app icons for all required sizes:
   - 20x20, 29x29, 40x40, 60x60, 76x76, 83.5x83.5, 1024x1024
3. Use App Icon Generator tools if needed

#### C. Add Launch Screen
1. Create a launch screen in `Assets.xcassets`
2. Or add a `LaunchScreen.storyboard`

### 2. **Configure App Store Connect**

#### A. Create App Record
1. Go to [App Store Connect](https://appstoreconnect.apple.com)
2. Click "My Apps" → "+" → "New App"
3. Fill in:
   - **Platform**: iOS
   - **Name**: Patchd
   - **Primary Language**: English
   - **Bundle ID**: com.IYA.Jericho.Patchd
   - **SKU**: patchd-2024 (unique identifier)

#### B. Add App Information
1. **App Information**:
   - Category: Photo & Video
   - Content Rights: No
   - Age Rating: 4+ (camera app)

2. **Pricing and Availability**:
   - Price: Free
   - Availability: All countries

### 3. **Archive and Upload**

#### A. Archive Your App
1. In Xcode, select "Any iOS Device" as destination
2. Go to **Product** → **Archive**
3. Wait for archive to complete

#### B. Upload to App Store Connect
1. In Organizer window, click **"Distribute App"**
2. Select **"App Store Connect"**
3. Choose **"Upload"**
4. Select your team and click **"Upload"**
5. Wait for processing (5-30 minutes)

### 4. **Set Up TestFlight**

#### A. Add Test Information
In App Store Connect:
1. Go to your app → **TestFlight** tab
2. Click **"Add Build"** (after processing completes)
3. Add **"What to Test"** information:
   ```
   Test the camera collage functionality:
   - Drag to capture images from camera
   - Test front/back camera switching
   - Try undo, clear, and share features
   - Test on different iPhone models
   - Report any crashes or issues
   ```

#### B. Add Internal Testers
1. Go to **"Internal Testing"**
2. Click **"+"** to add testers
3. Add email addresses of team members
4. Send invitations

#### C. Add External Testers (Optional)
1. Go to **"External Testing"**
2. Create a new group (e.g., "Beta Testers")
3. Add build to the group
4. Add tester email addresses
5. Submit for Beta App Review (required for external testers)

### 5. **Camera Permissions Setup**

#### A. Add Required Permissions
In Xcode project settings:
1. Go to **Info** tab
2. Add these entries:
   - **Key**: `NSCameraUsageDescription`
   - **Value**: `This app needs camera access to capture photos for your collage`
   - **Key**: `NSPhotoLibraryUsageDescription`
   - **Value**: `This app needs photo library access to save your collage`

#### B. Test on Real Devices
- Camera doesn't work in simulator
- Test on various iPhone models
- Test both front and back cameras

## 📱 **Testing Checklist**

### Before Uploading:
- [ ] App builds without errors
- [ ] Camera permissions are properly configured
- [ ] App icons are added
- [ ] Launch screen is configured
- [ ] Version and build numbers are set

### After Uploading:
- [ ] Build appears in App Store Connect
- [ ] Internal testers can install and test
- [ ] Camera functionality works on real devices
- [ ] No crashes during normal usage
- [ ] All features work as expected

## 🐛 **Common Issues & Solutions**

### Issue: "Missing required icon file"
**Solution**: Add all required app icon sizes to Assets.xcassets

### Issue: "Invalid bundle identifier"
**Solution**: Ensure bundle ID matches exactly in Xcode and App Store Connect

### Issue: "Missing camera usage description"
**Solution**: Add NSCameraUsageDescription to Info.plist

### Issue: "Build processing failed"
**Solution**: Check for code signing issues and try uploading again

## 📊 **TestFlight Benefits**

1. **Real Device Testing**: Test camera functionality on actual iPhones
2. **Crash Reports**: Automatic crash reporting and analytics
3. **Feedback Collection**: Built-in feedback system for testers
4. **Version Management**: Easy distribution of new builds
5. **Beta App Review**: Apple reviews external beta builds

## 🎯 **Next Steps After TestFlight**

1. **Collect Feedback**: Gather tester feedback and bug reports
2. **Fix Issues**: Address any problems found during testing
3. **Iterate**: Upload new builds with fixes
4. **Prepare for App Store**: When ready, submit for App Store review

## 📞 **Support Resources**

- [App Store Connect Help](https://help.apple.com/app-store-connect/)
- [TestFlight Documentation](https://developer.apple.com/testflight/)
- [App Store Review Guidelines](https://developer.apple.com/app-store/review/guidelines/)

Your Patchd app is perfect for TestFlight testing since it requires real camera functionality that can't be tested in the simulator! 📸✨
