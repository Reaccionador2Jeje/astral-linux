#!/bin/sh
set -eu

command -v eggs >/dev/null 2>&1 || {
  echo "Penguins' Eggs is not installed; this live installer cannot start." >&2
  exit 1
}
command -v calamares >/dev/null 2>&1 || {
  echo "Calamares is not installed." >&2
  exit 1
}

if [ "$(id -u)" -eq 0 ]; then
  exec eggs sysinstall calamares "$@"
fi

if command -v pkexec >/dev/null 2>&1; then
  exec pkexec env DISPLAY="${DISPLAY:-}" XAUTHORITY="${XAUTHORITY:-}" eggs sysinstall calamares "$@"
fi

echo "Cannot request administrator privileges: pkexec is unavailable." >&2
exit 1
