#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
CAL="$ROOT/installers/calamares"
for file in settings.conf branding/astral/branding.desc branding/astral/show.qml modules/partition.conf modules/users.conf modules/bootloader.conf modules/locale.conf modules/keyboard.conf modules/unpackfs.conf astral-installer.desktop; do
  test -s "$CAL/$file" || { echo "Missing Calamares asset: $file" >&2; exit 1; }
done
for file in install-calamares.sh astral-installer-gui.sh; do
  test -s "$ROOT/scripts/$file"
  sh -n "$ROOT/scripts/$file"
done
grep -q 'branding: astral' "$CAL/settings.conf"
grep -q 'unpackfs' "$CAL/settings.conf"
grep -q 'bootloader' "$CAL/settings.conf"
grep -q 'pkexec' "$ROOT/scripts/astral-installer-gui.sh"
echo "ASTRAL Calamares integration assets: OK"
