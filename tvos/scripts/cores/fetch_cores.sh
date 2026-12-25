#!/usr/bin/env bash
# Downloads prebuilt tvOS libretro core dylibs from the libretro buildbot into
# tvos/Frameworks/Cores/staging/. For development only: a shipping build must
# compile the cores from pinned sources with dynarec disabled. wrap_frameworks.sh
# runs the no-JIT gate on whatever lands here either way.
#
# Usage: fetch_cores.sh [core ...]   (default: the v1 core set)

set -euo pipefail

CORES=("$@")
if [ ${#CORES[@]} -eq 0 ]; then
  # FBNeo is left out on purpose. Its license asks that frontends not
  # redistribute the core, and bundling it in the app would do exactly that.
  # tvOS has no WebView for EmulatorJS to fall back to either, so arcade has
  # no path here at all. This list, the iOS one, and appleBundledCores in
  # lib/util/game_cores.dart all have to agree, and game_cores_test.dart
  # fails if they drift.
  CORES=(fceumm snes9x gambatte mgba genesis_plus_gx pcsx_rearmed)
fi

BUILDBOT="https://buildbot.libretro.com/nightly/apple/tvos-arm64/latest"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAGING="$SCRIPT_DIR/../../Frameworks/Cores/staging"
mkdir -p "$STAGING"

for core in "${CORES[@]}"; do
  echo "==> $core"
  # The buildbot publishes mGBA without the _tvos suffix.
  name=""
  for candidate in "${core}_libretro_tvos" "${core}_libretro"; do
    zip="$STAGING/$candidate.dylib.zip"
    if curl -fL --retry 3 -o "$zip" "$BUILDBOT/$candidate.dylib.zip"; then
      name="$candidate"
      break
    fi
    rm -f "$zip"
  done
  [ -n "$name" ] || { echo "error: the buildbot has no tvOS build of $core" >&2; exit 1; }
  unzip -o -q "$zip" -d "$STAGING"
  rm -f "$zip"
  dylib="$STAGING/$name.dylib"
  [ -f "$dylib" ] || { echo "error: $dylib missing after unzip" >&2; exit 1; }
  lipo -info "$dylib" | grep -q arm64 || { echo "error: $core is not arm64" >&2; exit 1; }
done

echo "done: $(ls "$STAGING" | wc -l | tr -d ' ') dylibs in $STAGING"
echo "next: wrap_frameworks.sh"
