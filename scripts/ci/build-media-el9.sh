#!/usr/bin/env bash
# Builds FFmpeg, libass, libplacebo and libmpv on Enterprise Linux 9 for the AppImage
# and bundled tarball, which are built on EL9 so they run on any system at
# least as new (glibc 2.34). EL9 has no FFmpeg, its libplacebo (EPEL, 6.338) is
# older than mpv 0.42 accepts, and its libass can't wrap text without spaces, so
# they come from source.
#
#   build-media-el9.sh deps          installs the build dependencies (as root)
#   build-media-el9.sh build PREFIX  builds into PREFIX
#
# deps also has to run when PREFIX comes from a cache: the libraries the build
# links from EL9 and EPEL (dav1d, fribidi, ...) are bundled from the system.
#
# FFmpeg is configured for playback only. TLS goes through OpenSSL 3, the
# system's wherever there is one, so certificates are checked against the
# system's own trust store, and a bundled fallback elsewhere (see
# bundle_fallback_openssl in build-linux.sh). OpenSSL 3 is Apache-2.0, so
# FFmpeg needs --enable-version3 for it, making the build GPLv3, the same
# license as Moonfin.
set -euo pipefail

FFMPEG_VERSION=n8.1.4
LIBUNIBREAK_VERSION=6.1
LIBASS_VERSION=0.17.5
LIBPLACEBO_VERSION=v7.387.0
MPV_VERSION=v0.42.0
MESON_VERSION=1.13.1

install_deps() {
  dnf install -y -q dnf-plugins-core epel-release
  dnf config-manager --set-enabled crb
  dnf install -y -q \
    git gcc gcc-c++ clang make cmake ninja-build pkgconf-pkg-config nasm diffutils \
    python3.12 python3.12-pip \
    openssl-devel zlib-devel bzip2-devel xz-devel libxml2-devel \
    libdav1d-devel zvbi-devel speex-devel nv-codec-headers vulkan-headers \
    libva-devel libvdpau-devel libdrm-devel mesa-libgbm-devel \
    mesa-libEGL-devel mesa-libGL-devel libglvnd-devel \
    libX11-devel libXext-devel libXfixes-devel libXpresent-devel libXrandr-devel \
    libXScrnSaver-devel libXv-devel libxkbcommon-devel \
    freetype-devel fribidi-devel harfbuzz-devel fontconfig-devel lcms2-devel libdovi-devel xxhash-devel libjpeg-turbo-devel \
    zimg-devel rubberband-devel uchardet-devel \
    libarchive-devel luajit-devel libdisplay-info-devel \
    alsa-lib-devel pulseaudio-libs-devel pipewire-devel
  python3.12 -m pip install --quiet "meson==$MESON_VERSION"
}

# release_library PREFIX [configure option...] -- URL: builds a release tarball,
# which comes with its configure script.
release_library() {
  local prefix="$1" options=() source
  shift
  while [ "$1" != -- ]; do options+=("$1"); shift; done
  source="$(mktemp -d "$src/library.XXXXXX")"
  # Into a file, so a retry starts over, and one that stalls for 30 seconds
  # counts as failed.
  curl -fsSL --retry 3 --connect-timeout 30 --speed-limit 1000 --speed-time 30 \
    -o "$source.tar.gz" "$2"
  tar -xzf "$source.tar.gz" -C "$source" --strip-components=1
  (
    cd "$source"
    ./configure --quiet --prefix="$prefix" --libdir="$prefix/lib" "${options[@]}"
    make -j"$(nproc)" >/dev/null
    make install >/dev/null
  )
}

build() {
  local prefix="$1"
  src="$(mktemp -d)"
  # Global rather than local, since the trap runs after build() has returned.
  trap 'rm -rf "$src"' EXIT
  export PKG_CONFIG_PATH="$prefix/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
  local jobs
  jobs="$(nproc)"

  git clone --quiet --depth 1 --branch "$FFMPEG_VERSION" \
    https://github.com/FFmpeg/FFmpeg.git "$src/ffmpeg"
  # The ffmpeg and ffprobe programs only serve to compare the feature set with
  # other builds; the packages bundle just the libraries. avdevice is for
  # capture devices, which mpv can do without.
  (
    cd "$src/ffmpeg"
    ./configure --prefix="$prefix" --libdir="$prefix/lib" \
      --enable-shared --disable-static --enable-pic \
      --enable-gpl --enable-version3 \
      --disable-doc --disable-ffplay --disable-avdevice \
      --enable-openssl --enable-libxml2 --enable-libdav1d \
      --enable-libzvbi --enable-libspeex \
      --enable-vaapi --enable-vdpau --enable-ffnvcodec --enable-nvdec --enable-cuda-llvm \
      --enable-vulkan --enable-libdrm
    make -j"$jobs" >/dev/null
    make install >/dev/null
  )

  # mpv asks libass to wrap long subtitle lines that have no spaces, as in
  # Chinese and Japanese. libass needs libunibreak for that, which EL9 and EPEL
  # don't have, and without it such a line runs off the screen. It's linked
  # into libass, so the bundle has one library fewer.
  release_library "$prefix" --disable-shared --enable-static --with-pic -- \
    "https://github.com/adah1972/libunibreak/releases/download/libunibreak_${LIBUNIBREAK_VERSION//./_}/libunibreak-$LIBUNIBREAK_VERSION.tar.gz"
  # Not with Meson: that build exports libass's private symbols as well.
  release_library "$prefix" --enable-shared --disable-static --enable-asm --enable-libunibreak -- \
    "https://github.com/libass/libass/releases/download/$LIBASS_VERSION/libass-$LIBASS_VERSION.tar.gz"

  # Static and linked into libmpv with its symbols hidden, so the bundle has
  # one library fewer and libplacebo's unversioned pl_* names never meet
  # another copy.
  git clone --quiet --depth 1 --recursive --shallow-submodules \
    --branch "$LIBPLACEBO_VERSION" https://github.com/haasn/libplacebo.git "$src/libplacebo"
  meson setup "$src/libplacebo/build" "$src/libplacebo" \
    --prefix="$prefix" --libdir=lib --buildtype=release \
    -Ddefault_library=static -Db_staticpic=true \
    -Dvulkan=disabled -Dd3d11=disabled -Ddemos=false -Dtests=false
  meson install -C "$src/libplacebo/build" --quiet

  git clone --quiet --depth 1 --branch "$MPV_VERSION" \
    https://github.com/mpv-player/mpv.git "$src/mpv"
  # Wayland stays off: EL9's wayland-client (1.21) is older than mpv asks for,
  # and media_kit draws through the render API rather than mpv's own windows.
  # DRM is required explicitly, because without libdisplay-info it would drop
  # out silently and take vaapi-drm with it.
  # PipeWire's audio output stays off too: it would make libpipewire a hard
  # dependency, so systems without PipeWire (FreeBSD's Linux layer, PulseAudio
  # or ALSA-only installs) could not start the app. PipeWire desktops play
  # through pipewire-pulse instead.
  meson setup "$src/mpv/build" "$src/mpv" \
    --prefix="$prefix" --libdir=lib --buildtype=release \
    -Dlibmpv=true -Dcplayer=false -Dbuild-date=false \
    -Dlibavdevice=disabled -Dwayland=disabled -Dvulkan=disabled -Dpipewire=disabled \
    -Ddrm=enabled -Dvaapi-drm=enabled \
    -Dc_link_args=-Wl,--exclude-libs,ALL
  meson install -C "$src/mpv/build" --quiet

  # grep -q would stop reading early, and pipefail would then fail the check quietly.
  if nm -D --defined-only "$prefix/lib/libmpv.so.2" | grep ' pl_' >/dev/null; then
    echo "Error: libmpv exports libplacebo symbols." >&2
    exit 1
  fi
}

case "${1:-}" in
  deps) install_deps ;;
  build) build "${2:?usage: $0 build PREFIX}" ;;
  *) echo "usage: $0 deps | build PREFIX" >&2; exit 1 ;;
esac
