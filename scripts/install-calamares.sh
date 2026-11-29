#!/bin/sh
set -eu

if [ "$(id -u)" -ne 0 ]; then
  echo "Run this installer with sudo." >&2
  exit 1
fi

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
CAL="$ROOT/installers/calamares"
for file in "$CAL/settings.conf" "$CAL/branding/astral/branding.desc" "$CAL/modules/partition.conf" "$CAL/modules/users.conf" "$CAL/modules/bootloader.conf" "$CAL/modules/unpackfs.conf"; do
  [ -s "$file" ] || { echo "Missing Calamares asset: $file" >&2; exit 1; }
done

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends calamares policykit-1

command -v calamares >/dev/null 2>&1 || {
  echo "Calamares package did not provide the calamares executable." >&2
  exit 1
}
install -d /etc/calamares/modules /usr/share/calamares/branding/astral /usr/share/applications /usr/local/bin
install -m 0644 "$CAL/settings.conf" /etc/calamares/settings.conf
cp -R "$CAL/modules/." /etc/calamares/modules/
cp -R "$CAL/branding/astral/." /usr/share/calamares/branding/astral/
install -m 0755 "$ROOT/scripts/astral-installer-gui.sh" /usr/local/bin/astral-installer-gui
install -m 0644 "$CAL/astral-installer.desktop" /usr/share/applications/astral-installer.desktop

echo "ASTRAL Calamares configuration installed."
echo "Launch 'Install ASTRAL Linux' from the live desktop. Test only in a VM with a disposable disk."
