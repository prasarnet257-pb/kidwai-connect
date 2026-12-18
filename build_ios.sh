#!/bin/bash
# iOS IPA Build Script for RWA Type 5 East Kidwai Nagar (Kidwai Connect)

set -e

echo "=== 🚀 Building iOS IPA for Kidwai Connect ==="

# 1. Fetch Flutter pub dependencies
flutter pub get

# 2. Run Pod install for iOS CocoaPods
cd ios
pod install
cd ..

# 3. Build release iOS Archive / IPA
flutter build ipa --export-options-plist=ios/ExportOptions.plist --release

echo "=== ✅ iOS IPA Build Completed Successfully! ==="
echo "Artifact location: build/ios/ipa/kidwai_connect.ipa"
