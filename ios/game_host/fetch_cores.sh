#!/usr/bin/env bash
# Downloads prebuilt iOS libretro core dylibs from the libretro buildbot into
# ios/game_host/cores/staging/. For development only: a shipping build must
# compile the cores from pinned sources with dynarec disabled (build_cores.sh).
# wrap_frameworks.sh runs the no-JIT gate on whatever lands here either way.
#
# Usage: fetch_cores.sh [core ...]   (default: the bundled core set)

set -euo pipefail

CORES=("$@")
if [ ${#CORES[@]} -eq 0 ]; then
  # FBNeo is left out on purpose. Its license asks that frontends not
  # redistribute the core, and bundling it in the app would do exactly that,
  # so arcade runs through EmulatorJS here instead. This list, the tvOS one,
  # and appleBundledCores in lib/util/game_cores.dart all have to agree, and
  # game_cores_test.dart fails if they drift.
  CORES=(fceumm snes9x gambatte mgba genesis_plus_gx pcsx_rearmed)
fi

BUILDBOT="https://buildbot.libretro.com/nightly/apple/ios-arm64/latest"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAGING="$SCRIPT_DIR/cores/staging"
mkdir -p "$STAGING"

# Cores come and go from the nightly buildbot, so a missing one is skipped
# with a warning rather than sinking the whole set. A download that lands but
# is broken still stops everything, since that means something real is wrong.
fetched=0
skipped=()
for core in "${CORES[@]}"; do
  echo "==> $core"
  # The buildbot publishes mGBA without the _ios suffix.
  name=""
  for candidate in "${core}_libretro_ios" "${core}_libretro"; do
    zip="$STAGING/$candidate.dylib.zip"
    if curl -fL --retry 3 -o "$zip" "$BUILDBOT/$candidate.dylib.zip"; then
      name="$candidate"
      break
    fi
    rm -f "$zip"
  done
  if [ -z "$name" ]; then
    echo "warning: the buildbot has no iOS build of $core right now, skipping it" >&2
    skipped+=("$core")
    continue
  fi
  unzip -o -q "$zip" -d "$STAGING"
  rm -f "$zip"
  dylib="$STAGING/$name.dylib"
  [ -f "$dylib" ] || { echo "error: $dylib missing after unzip" >&2; exit 1; }
  lipo -info "$dylib" | grep -q arm64 || { echo "error: $core is not arm64" >&2; exit 1; }
  fetched=$((fetched + 1))
done

if [ "$fetched" -eq 0 ]; then
  echo "error: no cores could be fetched, the buildbot may be down" >&2
  exit 1
fi

if [ ${#skipped[@]} -gt 0 ]; then
  echo "skipped, no buildbot build today: ${skipped[*]}" >&2
fi
echo "done: $(ls "$STAGING" | wc -l | tr -d ' ') dylibs in $STAGING"
echo "next: wrap_frameworks.sh"
