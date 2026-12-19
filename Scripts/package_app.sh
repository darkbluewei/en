#!/usr/bin/env bash
set -euo pipefail

APP_NAME="SpeakFlow"
BUNDLE_ID="com.speakflow.macos"
VERSION="1.0.0"
BUILD_NUMBER="1"

BIN_PATH=".build/arm64-apple-macosx/release/${APP_NAME}"
if [ ! -f "$BIN_PATH" ]; then
  BIN_PATH=".build/release/${APP_NAME}"
fi

if [ ! -f "$BIN_PATH" ]; then
  echo "Error: compiled binary not found at $BIN_PATH"
  exit 1
fi

DIST_DIR="dist"
APP_BUNDLE="${DIST_DIR}/${APP_NAME}.app"
CONTENTS_DIR="${APP_BUNDLE}/Contents"
MACOS_DIR="${CONTENTS_DIR}/MacOS"
RESOURCES_DIR="${CONTENTS_DIR}/Resources"

rm -rf "$DIST_DIR"
mkdir -p "$MACOS_DIR" "$RESOURCES_DIR"

cp "$BIN_PATH" "${MACOS_DIR}/${APP_NAME}"
chmod +x "${MACOS_DIR}/${APP_NAME}"

cat > "${CONTENTS_DIR}/Info.plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleDevelopmentRegion</key>
    <string>zh_CN</string>
    <key>CFBundleExecutable</key>
    <string>${APP_NAME}</string>
    <key>CFBundleIdentifier</key>
    <string>${BUNDLE_ID}</string>
    <key>CFBundleInfoDictionaryVersion</key>
    <string>6.0</string>
    <key>CFBundleName</key>
    <string>${APP_NAME}</string>
    <key>CFBundleDisplayName</key>
    <string>${APP_NAME} 口语私教</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>${VERSION}</string>
    <key>CFBundleVersion</key>
    <string>${BUILD_NUMBER}</string>
    <key>LSMinimumSystemVersion</key>
    <string>15.0</string>
    <key>NSHighResolutionCapable</key>
    <true/>
    <key>NSPrincipalClass</key>
    <string>NSApplication</string>
    <key>NSMicrophoneUsageDescription</key>
    <string>SpeakFlow 需要使用麦克风来进行英语口语跟读录音与语音识别打分。</string>
    <key>NSSpeechRecognitionUsageDescription</key>
    <string>SpeakFlow 需要语音识别权限来评估你的英语发音并逐词高亮对比。</string>
</dict>
</plist>
EOF

# Ad-hoc code sign (no paid Apple Developer account needed)
codesign --force --deep --sign - "$APP_BUNDLE"

# Create ZIP archive
ditto -c -k --keepParent "$APP_BUNDLE" "${DIST_DIR}/${APP_NAME}-macOS-arm64.zip"

# Create DMG image
hdiutil create -volname "$APP_NAME" -srcfolder "$APP_BUNDLE" -ov -format UDZO "${DIST_DIR}/${APP_NAME}.dmg"

echo "Done! Artifacts created in ${DIST_DIR}/"
ls -lh "$DIST_DIR"
