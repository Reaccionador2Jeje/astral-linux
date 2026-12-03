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
grep -q 'live-build' "$README"
grep -q 'debootstrap' "$README"
grep -q 'ubuntu-24.04' "$WORKFLOW"
grep -q 'lb build' "$BUILD"
grep -q -- '--initramfs casper' "$BUILD"
grep -q -- '--bootloader syslinux' "$BUILD"
grep -q 'config/package-lists/astral.list.chroot' "$BUILD"
grep -q '^casper$' "$PACKAGES"
grep -q '^calamares$' "$PACKAGES"
grep -q '^calamares-settings-ubuntu-common$' "$PACKAGES"
if grep -n -E 'Penguins|eggs remaster|astral-eggs-vm|self-hosted' "$WORKFLOW" "$BUILD" "$README"; then
  echo "Legacy Penguins' Eggs build references remain in the active ISO pipeline." >&2
  exit 1
fi
echo "ASTRAL Ubuntu Live-Build ISO configuration checks passed."
