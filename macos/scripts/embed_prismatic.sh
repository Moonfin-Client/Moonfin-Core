#!/bin/sh
# Puts the Prismatic Engine library and the libraries it loads in the app's
# Frameworks folder, where the Dart binding opens the engine by name.
# shortcut: the libraries are Apple silicon only, add an Intel slice before a build with the engine ships for Intel Macs.
set -eu

LIBS="${PRISMATIC_FFMPEG_PREFIX:-$SRCROOT/../../ffmpeg-prismatic-apple/macos-arm64}/lib"
ENGINE="$LIBS/libprismatic_ffi.dylib"
if [ ! -f "$ENGINE" ]; then
  echo "warning: libprismatic_ffi.dylib not found in $LIBS, the Prismatic Engine backend will report unavailable at runtime"
  exit 0
fi

DEST="$TARGET_BUILD_DIR/$FRAMEWORKS_FOLDER_PATH"
mkdir -p "$DEST"
# The engine names each library it loads, so those names decide what ships.
LOADED="$(otool -L "$ENGINE" | sed -n 's|^[[:space:]]*@rpath/\(lib[^ ]*_prismatic[^ ]*\) .*|\1|p')"
for name in libprismatic_ffi.dylib $LOADED; do
  cp -fL "$LIBS/$name" "$DEST/$name"
  if [ -n "${EXPANDED_CODE_SIGN_IDENTITY:-}" ]; then
    codesign --force --sign "$EXPANDED_CODE_SIGN_IDENTITY" ${OTHER_CODE_SIGN_FLAGS:-} \
      --preserve-metadata=identifier "$DEST/$name"
  fi
done
