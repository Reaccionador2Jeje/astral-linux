#!/bin/sh
set -eu

if [ "$(id -u)" -ne 0 ]; then
  echo "Run this installer as root." >&2
  exit 1
fi

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
CAL="$ROOT/installers/calamares"
[ -s "$CAL/branding/astral/branding.desc" ] || {
  echo "Missing ASTRAL Calamares branding." >&2
  exit 1
}
[ -s "$CAL/branding/astral/show.qml" ] || {
  echo "Missing ASTRAL Calamares slideshow." >&2
  exit 1
}

command -v calamares >/dev/null 2>&1 || {
  echo "Calamares package is missing; add it to the Live-Build package list." >&2
  exit 1
}
command -v pkexec >/dev/null 2>&1 || {
  echo "pkexec is missing; add PolicyKit to the Live-Build package list." >&2
  exit 1
}
[ -s /etc/calamares/settings.conf ] || {
  echo "Ubuntu Calamares settings are missing; install calamares-settings-ubuntu-common." >&2
  exit 1
}
if grep -q '^branding:' /etc/calamares/settings.conf; then
  sed -i 's/^branding:.*/branding: astral/' /etc/calamares/settings.conf
else
  sed -i '1i branding: astral' /etc/calamares/settings.conf
fi

BRANDING_DIR=/usr/share/calamares/branding/astral
install -d "$BRANDING_DIR" /usr/share/applications /usr/local/bin
cp -R "$CAL/branding/astral/." "$BRANDING_DIR/"
install -m 0755 "$ROOT/scripts/astral-installer-gui.sh" /usr/local/bin/astral-installer-gui
install -m 0644 "$CAL/astral-installer.desktop" /usr/share/applications/astral-installer.desktop

echo "ASTRAL Calamares branding and graphical launcher installed."
