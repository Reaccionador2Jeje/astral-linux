#!/bin/bash
set -Eeuo pipefail

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
OUT_DIR=${ASTRAL_OUT_DIR:-"$ROOT/dist"}
ARCH=${ASTRAL_ARCH:-amd64}
CODENAME=${ASTRAL_UBUNTU_CODENAME:-noble}
BUILD_DIR=${ASTRAL_BUILD_DIR:-"$ROOT/.build/astral-ubuntu-live"}
AUTO_DIR=/usr/share/livecd-rootfs/live-build/auto

if [[ "$(id -u)" -ne 0 ]]; then
  echo "Run the Ubuntu livecd-rootfs pipeline as root (the GitHub workflow uses sudo)." >&2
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
[[ -n "$FREE_KB" && "$FREE_KB" -ge 25000000 ]] || {
  echo "Ubuntu livecd-rootfs needs at least 25 GB free disk space; found ${FREE_KB:-unknown} kB." >&2
  exit 2
}

export DEBIAN_FRONTEND=noninteractive
export NEEDRESTART_MODE=a

echo "[ASTRAL] Installing Canonical's Ubuntu live image build system..."
apt-get update
apt-get install -y --no-install-recommends \
  livecd-rootfs live-build debootstrap squashfs-tools xorriso \
  grub-pc-bin grub-efi-amd64-bin isolinux syslinux-common \
  mtools dosfstools rsync ca-certificates

for tool in "$AUTO_DIR/clean" "$AUTO_DIR/config" "$AUTO_DIR/build"; do
  [[ -x "$tool" ]] || { echo "Missing executable from livecd-rootfs: $tool" >&2; exit 1; }
done

echo "[ASTRAL] Preparing an isolated Ubuntu Noble live-build workspace..."
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"
cd "$BUILD_DIR"

mkdir -p config/package-lists config/includes.chroot/tmp/astral-build config/hooks/live
cp "$ROOT/installers/iso/config/package-lists/astral.list.chroot" config/package-lists/astral.list.chroot
cp -a "$ROOT/desktop" "$ROOT/scripts" "$ROOT/installers/calamares" config/includes.chroot/tmp/astral-build/
install -m 0755 "$ROOT/installers/iso/config/hooks/0100-astral-setup.hook.chroot" config/hooks/live/0100-astral-setup.hook.chroot

export ARCH PROJECT SUBPROJECT SUITE NOW BINARYFORMAT
ARCH="$ARCH"
PROJECT=ubuntu
SUBPROJECT=live
SUITE="$CODENAME"
NOW="$(date -u +%Y%m%d)"
BINARYFORMAT=iso-hybrid

echo "[ASTRAL] Configuring Canonical's Ubuntu live image pipeline..."
"$AUTO_DIR/clean"
"$AUTO_DIR/config"
echo "[ASTRAL] Building the Ubuntu Noble live filesystem and hybrid ISO..."
"$AUTO_DIR/build"

ISO_SOURCE=""
for candidate in "$BUILD_DIR/livecd.ubuntu.iso" "$BUILD_DIR/binary/livecd.ubuntu.iso" "$BUILD_DIR/binary"/*.iso "$BUILD_DIR"/*.iso; do
  if [[ -f "$candidate" && -s "$candidate" ]]; then
    ISO_SOURCE="$candidate"
    break
  fi
done
[[ -n "$ISO_SOURCE" ]] || {
  echo "livecd-rootfs completed without producing an ISO in $BUILD_DIR." >&2
  find "$BUILD_DIR" -maxdepth 4 -type f -name '*.iso' -print >&2 || true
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
