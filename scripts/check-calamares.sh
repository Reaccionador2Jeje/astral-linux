#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
CAL="$ROOT/installers/calamares"
for file in branding/astral/branding.desc branding/astral/show.qml astral-installer.desktop; do
  test -s "$CAL/$file" || { echo "Missing Calamares asset: $file" >&2; exit 1; }
done
for file in install-calamares.sh astral-installer-gui.sh; do
  test -s "$ROOT/scripts/$file"
  sh -n "$ROOT/scripts/$file"
done
grep -q '^componentName: eggs$' "$CAL/branding/astral/branding.desc"
grep -q '^strings:$' "$CAL/branding/astral/branding.desc"
grep -q '^slideshow: "show.qml"$' "$CAL/branding/astral/branding.desc"
grep -q 'eggs sysinstall calamares' "$ROOT/scripts/astral-installer-gui.sh"
grep -q '/etc/penguins-eggs.d/branding/calamares/branding' "$ROOT/scripts/install-calamares.sh"
grep -q 'calamares policykit-1' "$ROOT/scripts/install-calamares.sh"
echo "ASTRAL Calamares integration assets: OK"
