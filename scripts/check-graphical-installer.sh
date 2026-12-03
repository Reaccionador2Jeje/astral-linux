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
grep -q '^componentName: astral$' "$CAL/branding/astral/branding.desc"
grep -q 'exec calamares' "$ROOT/scripts/astral-installer-gui.sh"
grep -q '/usr/share/calamares/branding/astral' "$ROOT/scripts/install-calamares.sh"
echo "ASTRAL Calamares graphical-installer checks passed."
