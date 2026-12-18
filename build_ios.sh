#!/bin/bash
# iOS IPA Build Script for RWA Type 5 East Kidwai Nagar (Kidwai Connect)

set -e

echo "=== 🚀 Building iOS IPA for Kidwai Connect ==="

# 1. Fetch Flutter pub dependencies
flutter pub get

# 2. Deintegrate and fresh Pod install to sync Sandbox with Podfile.lock
cd ios
pod deintegrate || true
pod install --repo-update
cd ..

# 3. Build release iOS Archive / IPA
flutter build ipa --no-codesign

echo "=== ✅ iOS IPA Build Completed Successfully! ==="
echo "Artifact location: build/ios/archive/Runner.xcarchive"
