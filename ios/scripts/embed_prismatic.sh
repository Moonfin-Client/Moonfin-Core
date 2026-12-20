#!/bin/sh
# Puts the Prismatic Engine framework and the frameworks it loads in the app's
# Frameworks folder, where the Dart binding opens the engine by name.
# shortcut: the simulator frameworks are Apple silicon only, add an Intel slice before the engine has to run in a simulator on an Intel Mac.
set -eu

case "$PLATFORM_NAME" in
  appletvsimulator) SLICE=tvos-arm64-simulator ;;
  appletvos) SLICE=tvos-arm64 ;;
  iphonesimulator) SLICE=ios-arm64-simulator ;;
  *) SLICE=ios-arm64 ;;
esac
XCFRAMEWORKS="${PRISMATIC_XCFRAMEWORKS:-$SRCROOT/../../ffmpeg-prismatic-apple/xcframeworks/${SLICE%%-*}}"
if [ ! -d "$XCFRAMEWORKS/PrismaticEngine.xcframework/$SLICE" ]; then
  echo "warning: PrismaticEngine.xcframework not found in $XCFRAMEWORKS, the Prismatic Engine backend will report unavailable at runtime"
  exit 0
fi

DEST="$TARGET_BUILD_DIR/$FRAMEWORKS_FOLDER_PATH"
mkdir -p "$DEST"
for framework in "$XCFRAMEWORKS"/Prismatic*.xcframework/"$SLICE"/*.framework; do
  name="$(basename "$framework")"
  rm -rf "$DEST/$name"
  cp -R "$framework" "$DEST/$name"
  # An app has no use for the header, and taking it out changes what is signed.
  rm -rf "$DEST/$name/Headers" "$DEST/$name/Modules"
  codesign --force --sign "${EXPANDED_CODE_SIGN_IDENTITY:--}" ${OTHER_CODE_SIGN_FLAGS:-} \
    --preserve-metadata=identifier "$DEST/$name"
done
