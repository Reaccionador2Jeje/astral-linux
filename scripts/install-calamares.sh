#!/bin/sh
set -eu

if [ "$(id -u)" -ne 0 ]; then
  echo "Run this installer with sudo." >&2
  exit 1
fi

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
CAL="$ROOT/installers/calamares"
[ -s "$CAL/branding/astral/branding.desc" ] || {
  echo "Missing ASTRAL Calamares branding." >&2
  exit 1
}
[ -s "$CAL/branding/astral/show.qml" ] || {
  echo "Missing ASTRAL Calamares welcome screen." >&2
  exit 1
}

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends calamares policykit-1

command -v calamares >/dev/null 2>&1 || {
  echo "Calamares package did not provide the calamares executable." >&2
  exit 1
}
command -v eggs >/dev/null 2>&1 || {
  echo "Penguins' Eggs must be installed before configuring the installer." >&2
  exit 1
}

install -d /usr/share/calamares/branding/astral /usr/share/applications /usr/local/bin
cp -R "$CAL/branding/astral/." /usr/share/calamares/branding/astral/
install -m 0755 "$ROOT/scripts/astral-installer-gui.sh" /usr/local/bin/astral-installer-gui
install -m 0644 "$CAL/astral-installer.desktop" /usr/share/applications/astral-installer.desktop

echo "ASTRAL Calamares launcher and branding installed."
echo "Penguins' Eggs will generate the live-media-specific installer configuration at launch."
