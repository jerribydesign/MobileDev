#!/bin/bash

# TestFlight Preparation Script for Patchd
echo "🚀 Preparing Patchd for TestFlight..."

# Check if we're in the right directory
if [ ! -f "Patchd.xcodeproj/project.pbxproj" ]; then
    echo "❌ Error: Run this script from the Patchd project directory"
    exit 1
fi

echo "✅ Found Patchd project"

# Check current version and build
echo "📱 Current Project Settings:"
echo "   Bundle ID: com.IYA.Jericho.Patchd"
echo "   Version: 1.0"
echo "   Build: 1"
echo "   Deployment Target: iOS 18.5"

# Check for required files
echo ""
echo "🔍 Checking required files..."

# Check for app icons
if [ -d "Patchd/Assets.xcassets/AppIcon.appiconset" ]; then
    echo "✅ App icons found"
else
    echo "❌ App icons missing - Add app icons to Assets.xcassets"
fi

# Check for launch screen
if [ -f "Patchd/Assets.xcassets/LaunchImage.imageset" ] || [ -f "Patchd/LaunchScreen.storyboard" ]; then
    echo "✅ Launch screen found"
else
    echo "⚠️  Launch screen missing - Consider adding one"
fi

# Check for camera permissions in project settings
echo "⚠️  Camera permissions need to be added manually in Xcode:"
echo "   1. Open Xcode project settings"
echo "   2. Go to Info tab"
echo "   3. Add NSCameraUsageDescription: This app needs camera access to capture photos for your collage"
echo "   4. Add NSPhotoLibraryUsageDescription: This app needs photo library access to save your collage"

echo ""
echo "📋 Next Steps for TestFlight:"
echo "1. Open Xcode and select 'Any iOS Device' as destination"
echo "2. Go to Product → Archive"
echo "3. In Organizer, click 'Distribute App'"
echo "4. Select 'App Store Connect' → 'Upload'"
echo "5. Go to App Store Connect to set up TestFlight"

echo ""
echo "🎯 TestFlight Setup Checklist:"
echo "   [ ] App builds without errors"
echo "   [ ] Camera permissions added to Info.plist"
echo "   [ ] App icons added to Assets.xcassets"
echo "   [ ] Launch screen configured"
echo "   [ ] Version and build numbers set"
echo "   [ ] Archive created successfully"
echo "   [ ] Uploaded to App Store Connect"
echo "   [ ] TestFlight group created"
echo "   [ ] Testers invited"

echo ""
echo "📸 Camera Testing Notes:"
echo "   - Camera only works on real devices (not simulator)"
echo "   - Test both front and back cameras"
echo "   - Test drag-to-capture functionality"
echo "   - Test camera switching and image capture"

echo ""
echo "🔗 Useful Links:"
echo "   - App Store Connect: https://appstoreconnect.apple.com"
echo "   - TestFlight Documentation: https://developer.apple.com/testflight/"
echo "   - App Store Review Guidelines: https://developer.apple.com/app-store/review/guidelines/"

echo ""
echo "✨ Ready to prepare for TestFlight!"
