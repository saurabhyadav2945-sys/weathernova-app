#!/usr/bin/env bash
set -e
npm install
npx cap add android

# Location permissions (needed for the "My Location" button)
MANIFEST=android/app/src/main/AndroidManifest.xml
if ! grep -q ACCESS_FINE_LOCATION "$MANIFEST"; then
  sed -i 's#<uses-permission android:name="android.permission.INTERNET" />#<uses-permission android:name="android.permission.INTERNET" />\n    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />\n    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />#' "$MANIFEST"
fi

# App icon
# Remove default adaptive icon so our full-image icon is used
rm -rf android/app/src/main/res/mipmap-anydpi-v26
cp -r icons/* android/app/src/main/res/

npx cap sync android
chmod +x android/gradlew
