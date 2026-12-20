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
rm -rf android/app/src/main/res/mipmap-anydpi-v26
cp -r icons/* android/app/src/main/res/

# Status/navigation bar colors to match the app
STYLES=android/app/src/main/res/values/styles.xml
sed -i 's#<item name="windowNoTitle">true</item>#<item name="windowNoTitle">true</item>\n        <item name="android:statusBarColor">\#EAF6FF</item>\n        <item name="android:navigationBarColor">\#EAF6FF</item>\n        <item name="android:windowLightStatusBar">true</item>\n        <item name="android:windowLightNavigationBar">true</item>#' "$STYLES"

npx cap sync android
chmod +x android/gradlew
