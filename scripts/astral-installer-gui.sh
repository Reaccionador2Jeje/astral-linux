#!/bin/sh
set -eu
if [ "$(id -u)" -eq 0 ]; then
  exec calamares "$@"
fi
if command -v pkexec >/dev/null 2>&1; then
  exec pkexec env DISPLAY="${DISPLAY:-}" XAUTHORITY="${XAUTHORITY:-}" calamares "$@"
fi
echo "Cannot request administrator privileges: pkexec is unavailable." >&2
exit 1
