#!/bin/sh
set -eu

command -v calamares >/dev/null 2>&1 || {
  echo "Calamares is not installed." >&2
  exit 1
}

if [ "$(id -u)" -eq 0 ]; then
  exec calamares "$@"
fi

if command -v pkexec >/dev/null 2>&1; then
  exec pkexec calamares "$@"
fi

echo "Cannot request administrator privileges: pkexec is unavailable." >&2
exit 1
