#!/bin/bash
# Your app currently targets API level 29 and must target at least API level 30 to ensure it is built on the latest APIs optimized for security and performance. Change your app's target API level to at least 30. Learn More
set -e
cd "$(dirname "$0")/../"


echo "Incremented version in pubspec.yaml?"
read;
# Update version numbers
flutter pub get


flutter build appbundle

BUILD_PATH="build/app/outputs/bundle/release/"
VERSION=$(bundletool dump manifest --bundle $BUILD_PATH/app-release.aab --xpath /manifest/@android:versionName)
RELEASE_DIR="releases/v$VERSION/"


#flutter build apk


rm -Rf "$RELEASE_DIR" || true;
mkdir -p $RELEASE_DIR;

cp build/app/outputs/flutter-apk/* $RELEASE_DIR;
cp build/app/outputs/bundle/release/* $RELEASE_DIR;
cd $RELEASE_DIR;
rm *debug.apk *x86_64* *arm64* *armeabi* *-release.apk || true

rename 's/app/androidfromzero-'$VERSION'/' *
rename 's/-release//' *

echo "Release dir: $RELEASE_DIR"
