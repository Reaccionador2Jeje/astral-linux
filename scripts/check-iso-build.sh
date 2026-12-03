#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
WORKFLOW="$ROOT/.github/workflows/iso-build.yml"
BUILD="$ROOT/installers/iso/build-iso.sh"
README="$ROOT/installers/iso/README.md"
PACKAGES="$ROOT/installers/iso/config/package-lists/astral.list.chroot"
HOOK="$ROOT/installers/iso/config/hooks/0100-astral-setup.hook.chroot"

bash -n "$BUILD"
sh -n "$HOOK"
test -s "$PACKAGES"
test -s "$ROOT/desktop/pixel/astral-pixel.desktop"
test -s "$ROOT/desktop/pixel/openbox/rc.xml"
test -s "$ROOT/desktop/pixel/tint2/tint2rc"
grep -q 'livecd-rootfs' "$README"
grep -q 'livecd-rootfs' "$BUILD"
grep -q 'ubuntu-24.04' "$WORKFLOW"
grep -q 'AUTO_DIR/config' "$BUILD"
grep -q 'AUTO_DIR/build' "$BUILD"
grep -q 'PROJECT=ubuntu' "$BUILD"
grep -q 'SUBPROJECT=live' "$BUILD"
grep -q '^casper$' "$PACKAGES"
grep -q '^calamares$' "$PACKAGES"
grep -q '^calamares-settings-ubuntu-common$' "$PACKAGES"
if grep -n -E 'penguins-eggs|eggs-remaster|astral-eggs-vm|self-hosted' "$WORKFLOW" "$BUILD"; then
  echo "Legacy or unsupported ISO builder references remain in the active pipeline." >&2
  exit 1
fi
echo "ASTRAL Ubuntu livecd-rootfs ISO configuration checks passed."
