#!/bin/bash
set -Eeuo pipefail

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
OUT_DIR=${ASTRAL_OUT_DIR:-"$ROOT/dist"}
ARCH=${ASTRAL_ARCH:-amd64}
CODENAME=${ASTRAL_UBUNTU_CODENAME:-noble}
CONFIG_DIR="$ROOT/config"

if [[ "$(id -u)" -ne 0 ]]; then
  echo "Run the Live-Build pipeline as root (the GitHub workflow uses sudo)." >&2
  exit 1
fi
[[ "$ARCH" == amd64 ]] || { echo "Only amd64 is currently supported." >&2; exit 2; }
[[ "$CODENAME" == noble ]] || { echo "Only Ubuntu 24.04 Noble is configured." >&2; exit 2; }
. /etc/os-release
[[ "${ID:-}" == ubuntu && "${VERSION_ID:-}" == 24.04 ]] || {
  echo "Build host must be Ubuntu 24.04; found ${PRETTY_NAME:-unknown}." >&2
  exit 2
}
[[ "$(dpkg --print-architecture)" == amd64 ]] || {
  echo "Build host architecture must be amd64." >&2
  exit 2
}

FREE_KB=$(df -Pk "$ROOT" | awk 'NR == 2 { print $4 }')
[[ -n "$FREE_KB" && "$FREE_KB" -ge 15000000 ]] || {
  echo "Live-Build needs at least 15 GB free disk space; found ${FREE_KB:-unknown} kB." >&2
  exit 2
}
command -v apt-get >/dev/null
export DEBIAN_FRONTEND=noninteractive
export NEEDRESTART_MODE=a

echo "[ASTRAL] Installing Ubuntu Live-Build toolchain..."
apt-get update
apt-get install -y --no-install-recommends \
  live-build debootstrap squashfs-tools xorriso isolinux syslinux-common \
  grub-pc-bin grub-efi-amd64-bin mtools dosfstools rsync \
  ca-certificates

command -v lb >/dev/null
command -v debootstrap >/dev/null
command -v mksquashfs >/dev/null
command -v xorriso >/dev/null

echo "[ASTRAL] Cleaning any previous generated Live-Build tree..."
lb clean --purge || true

echo "[ASTRAL] Preparing the Live-Build configuration..."
mkdir -p "$CONFIG_DIR/package-lists" "$CONFIG_DIR/includes.chroot/tmp/astral-build" "$CONFIG_DIR/hooks/live"
cp "$ROOT/installers/iso/config/package-lists/astral.list.chroot" "$CONFIG_DIR/package-lists/astral.list.chroot"
rm -rf "$CONFIG_DIR/includes.chroot/tmp/astral-build"
mkdir -p "$CONFIG_DIR/includes.chroot/tmp/astral-build"
cp -a "$ROOT/desktop" "$ROOT/scripts" "$ROOT/installers/calamares" "$CONFIG_DIR/includes.chroot/tmp/astral-build/"
install -m 0755 "$ROOT/installers/iso/config/hooks/0100-astral-setup.hook.chroot" "$CONFIG_DIR/hooks/live/0100-astral-setup.hook.chroot"

lb config \
  --distribution "$CODENAME" \
  --architectures "$ARCH" \
  --binary-images iso-hybrid \
  --bootloader syslinux \
  --bootstrap debootstrap \
  --initramfs casper \
  --archive-areas "main universe restricted multiverse" \
  --apt-recommends false \
  --apt-secure true \
  --checksums sha256 \
  --bootappend-live "boot=casper quiet splash noeject"

echo "[ASTRAL] Building Ubuntu 24.04 Live filesystem and hybrid ISO..."
lb build

ISO_SOURCE=$(find "$ROOT/binary" -maxdepth 1 -type f -name '*.iso' -size +100M -print -quit)
[[ -n "$ISO_SOURCE" && -s "$ISO_SOURCE" ]] || {
  echo "Live-Build finished without producing an ISO in $ROOT." >&2
  find "$ROOT" -maxdepth 3 -type f -name '*.iso' -print >&2 || true
  exit 1
}

mkdir -p "$OUT_DIR"
rm -f "$OUT_DIR/astral-classic-amd64.iso" "$OUT_DIR/astral-classic-amd64.iso.sha256"
install -m 0644 "$ISO_SOURCE" "$OUT_DIR/astral-classic-amd64.iso"
(
  cd "$OUT_DIR"
  sha256sum astral-classic-amd64.iso > astral-classic-amd64.iso.sha256
)
echo "[ASTRAL] Created $OUT_DIR/astral-classic-amd64.iso"
