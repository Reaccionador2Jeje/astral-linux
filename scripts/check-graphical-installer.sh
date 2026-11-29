#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
CAL="$ROOT/installers/calamares"
test -s "$CAL/branding/astral/branding.desc"
test -s "$CAL/branding/astral/show.qml"
test -s "$CAL/astral-installer.desktop"
test -s "$ROOT/scripts/install-calamares.sh"
test -s "$ROOT/scripts/astral-installer-gui.sh"

sh -n "$ROOT/scripts/install-calamares.sh"
sh -n "$ROOT/scripts/astral-installer-gui.sh"

grep -q '^componentName: eggs$' "$CAL/branding/astral/branding.desc"
grep -q '^strings:$' "$CAL/branding/astral/branding.desc"
grep -q '^slideshow: "show.qml"$' "$CAL/branding/astral/branding.desc"
grep -q 'eggs sysinstall calamares' "$ROOT/scripts/astral-installer-gui.sh"
grep -q '/etc/penguins-eggs.d/branding/calamares/branding' "$ROOT/scripts/install-calamares.sh"
grep -q 'calamares policykit-1' "$ROOT/scripts/install-calamares.sh"
grep -q 'scripts/install-calamares.sh' "$ROOT/installers/iso/build-iso.sh"

echo "ASTRAL Eggs-backed Calamares graphical-installer checks passed."
