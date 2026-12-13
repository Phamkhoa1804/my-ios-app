#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT"

if [ "$(uname -s)" != "Darwin" ]; then
  echo "iOS builds require macOS with Xcode. Run this script on a Mac." >&2
  exit 1
fi
if ! command -v xcodebuild >/dev/null 2>&1; then
  echo "Xcode 27+ and Xcode Command Line Tools are required." >&2
  exit 1
fi
if ! command -v npm >/dev/null 2>&1; then
  echo "Node.js and npm are required. Install a current Node.js LTS release." >&2
  exit 1
fi

npm install
npm run prepare:web

if [ ! -d ios ]; then
  npx cap add ios
else
  npx cap sync ios
fi

PROJECT="ios/App/App.xcodeproj"
SCHEME="App"
if [ ! -d "$PROJECT" ]; then
  echo "Capacitor did not create $PROJECT; cannot continue." >&2
  exit 1
fi

BUILD_ID=$(date +%Y%m%d-%H%M%S)
BUILD_DIR="$ROOT/build/ios-unsigned-$BUILD_ID"
ARCHIVE="$BUILD_DIR/MangCapLab.xcarchive"
PAYLOAD="$BUILD_DIR/Payload"
IPA="$BUILD_DIR/MangCapLab-unsigned.ipa"
mkdir -p "$BUILD_DIR"

xcodebuild -resolvePackageDependencies -project "$PROJECT" -scheme "$SCHEME"
xcodebuild \
  -project "$PROJECT" \
  -scheme "$SCHEME" \
  -configuration Release \
  -destination 'generic/platform=iOS' \
  -archivePath "$ARCHIVE" \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY='' \
  archive

APP="$ARCHIVE/Products/Applications/App.app"
if [ ! -d "$APP" ]; then
  echo "Xcode archive completed, but App.app was not found at $APP." >&2
  exit 1
fi

mkdir -p "$PAYLOAD"
ditto "$APP" "$PAYLOAD/App.app"
(cd "$BUILD_DIR" && ditto -c -k --keepParent Payload "$IPA")

echo "Unsigned archive: $ARCHIVE"
echo "Unsigned IPA package: $IPA"
echo "This IPA is not installable until it is signed with a valid certificate and provisioning profile."
