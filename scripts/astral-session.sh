#!/bin/sh
set -eu
STYLE=${1:-PIXEL}
case "$STYLE" in PIXEL|DOSERA|MOSAIC|FORGE|NOVA|HORIZON|AEROLITH|PRISM|LUMEN|TILESHIFT|METROVA) ;; *) echo "Unknown ASTRAL personality: $STYLE" >&2; exit 2 ;; esac
SOURCE="/usr/share/astral/styles/$STYLE"
[ -d "$SOURCE/openbox" ] || { echo "ASTRAL style is not installed: $STYLE" >&2; exit 1; }
: "${HOME:?HOME is not set}"
export XDG_CONFIG_HOME="$HOME/.config/astral/$STYLE"
mkdir -p "$XDG_CONFIG_HOME/openbox"
cp "$SOURCE/openbox/rc.xml" "$XDG_CONFIG_HOME/openbox/rc.xml"
cp "$SOURCE/openbox/menu.xml" "$XDG_CONFIG_HOME/openbox/menu.xml"
cp "$SOURCE/openbox/autostart" "$XDG_CONFIG_HOME/openbox/autostart"
export ASTRAL_STYLE="$STYLE"
exec openbox-session
