#!/usr/bin/env bash
# Launches the AppImage on the distro of the container it runs in and fails
# unless the app is still running after 30 seconds. Only what a desktop would
# provide is installed: X, the Mesa drivers, libva, a session bus, the XDG user
# directories and the libraries the AppImage leaves to the system (see
# runtime_skip_pattern in build-linux.sh). Anything else it needs, it has to
# bring along, so a library missing from the bundle fails here.
#
# The AppImage is extracted rather than mounted, the way it runs where FUSE is
# missing. With a second argument, the screen is saved there as an xwd image
# just before the app is stopped. Xvfb keeps its framebuffer in that format
# under -fbdir, so no screenshot tool is needed.
set -euo pipefail

APPIMAGE="${1:?usage: $0 APPIMAGE [SCREENSHOT]}"
SCREENSHOT="${2:-}"

if command -v dnf >/dev/null; then
  # Installed by path where EL9 and Fedora name the packages differently.
  dnf install -y -q \
    /usr/bin/Xvfb /usr/bin/dbus-run-session /usr/bin/xdg-user-dirs-update \
    mesa-dri-drivers mesa-libEGL mesa-libGL libglvnd-gles mesa-libgbm libdrm \
    gtk3 libXScrnSaver libXv pulseaudio-libs alsa-lib \
    libwayland-client libwayland-cursor libwayland-egl libwayland-server \
    openssl-libs systemd-libs libva > /dev/null
elif command -v apt-get >/dev/null; then
  export DEBIAN_FRONTEND=noninteractive
  apt-get update -q > /dev/null
  # Ubuntu 24.04 and Debian 13 renamed some of these with a t64 suffix.
  pkg() { apt-cache show "$1t64" > /dev/null 2>&1 && echo "$1t64" || echo "$1"; }
  apt-get install -y -q --no-install-recommends \
    xvfb dbus xdg-user-dirs \
    libgl1-mesa-dri libegl1 libgl1 libgles2 libgbm1 libdrm2 \
    "$(pkg libgtk-3-0)" libxss1 libxv1 libpulse0 "$(pkg libasound2)" \
    libwayland-client0 libwayland-cursor0 libwayland-egl1 libwayland-server0 \
    "$(pkg libssl3)" libsystemd0 libva2 libva-drm2 libva-x11-2 > /dev/null
elif command -v pacman >/dev/null; then
  pacman -Syu --noconfirm --needed -q \
    xorg-server-xvfb dbus xdg-user-dirs \
    mesa libglvnd libdrm gtk3 libxss libxv libpulse alsa-lib wayland \
    openssl systemd-libs libva > /dev/null
else
  echo "No supported package manager in this container." >&2
  exit 1
fi

mkdir -p /tmp/xvfb
Xvfb :99 -screen 0 1280x720x24 -fbdir /tmp/xvfb -nolisten tcp &
export DISPLAY=:99
xdg-user-dirs-update

cd /tmp
"$APPIMAGE" --appimage-extract > /dev/null
dbus-run-session -- ./squashfs-root/AppRun > launch.log 2>&1 &
app=$!
sleep 30

if ! kill -0 "$app" 2>/dev/null; then
  status=0
  wait "$app" || status=$?
  cat launch.log
  echo "The AppImage quit with status $status before 30 seconds were up."
  exit 1
fi

if [ -n "$SCREENSHOT" ]; then
  cp /tmp/xvfb/Xvfb_screen0 "$SCREENSHOT"
fi
kill "$app"
cat launch.log
