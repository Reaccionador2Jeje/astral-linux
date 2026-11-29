#!/bin/sh
set -eu
if [ "$(id -u)" -ne 0 ]; then
  echo "Run with sudo: sudo sh scripts/install-astral-desktops.sh" >&2
  exit 1
fi
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
PIXEL="$ROOT/desktop/pixel"
for file in "$PIXEL/openbox/rc.xml" "$PIXEL/openbox/menu.xml" "$PIXEL/tint2/tint2rc" "$PIXEL/wallpaper.svg"; do
  test -s "$file" || { echo "Missing base desktop asset: $file" >&2; exit 1; }
done
install -d /usr/local/bin /usr/share/astral/styles /usr/share/xsessions
install -m 0755 "$ROOT/scripts/astral-session.sh" /usr/local/bin/astral-session
STYLES="PIXEL DOSERA MOSAIC FORGE NOVA HORIZON AEROLITH PRISM LUMEN TILESHIFT METROVA"
for STYLE in $STYLES; do
  case "$STYLE" in
    PIXEL) BG="#d7dce5"; FG="#18202c"; ACTIVE="#b8c5d8"; ACCENT="#596579"; LABEL="Classic desktop";;
    DOSERA) BG="#20252b"; FG="#d8e0e8"; ACTIVE="#394957"; ACCENT="#69b7a5"; LABEL="Compact retro workspace";;
    MOSAIC) BG="#dce8e8"; FG="#183238"; ACTIVE="#a8c9c8"; ACCENT="#477f83"; LABEL="Panel workspace";;
    FORGE) BG="#292d32"; FG="#e5e7e9"; ACTIVE="#454d55"; ACCENT="#c28b54"; LABEL="Productivity desktop";;
    NOVA) BG="#302b49"; FG="#f5edff"; ACTIVE="#574b7a"; ACCENT="#e18cc4"; LABEL="Colorful multimedia desktop";;
    HORIZON) BG="#d9e9e2"; FG="#18352e"; ACTIVE="#a7cbbd"; ACCENT="#4c8d79"; LABEL="Friendly blue-green desktop";;
    AEROLITH) BG="#dce5ef"; FG="#203448"; ACTIVE="#afc6dc"; ACCENT="#6c91b5"; LABEL="Layered airy desktop";;
    PRISM) BG="#29283b"; FG="#f2efff"; ACTIVE="#4b456c"; ACCENT="#a99be8"; LABEL="Luminous glass-inspired desktop";;
    LUMEN) BG="#e6e8ec"; FG="#242a35"; ACTIVE="#c5cedb"; ACCENT="#7189aa"; LABEL="Refined desktop";;
    TILESHIFT) BG="#202a35"; FG="#ffffff"; ACTIVE="#315b78"; ACCENT="#27a9c2"; LABEL="Touch-first tile workspace";;
    METROVA) BG="#e4e9ed"; FG="#1d2d3b"; ACTIVE="#b6c9d8"; ACCENT="#287ca6"; LABEL="Hybrid tile and desktop";;
  esac
  DEST="/usr/share/astral/styles/$STYLE"
  install -d "$DEST/openbox" "$DEST/tint2"
  install -m 0644 "$PIXEL/openbox/rc.xml" "$DEST/openbox/rc.xml"
  sed "s/PIXEL/$STYLE/g" "$PIXEL/openbox/menu.xml" > "$DEST/openbox/menu.xml"
  cat > "$DEST/tint2/tint2rc" <<EOF
# ASTRAL $STYLE panel theme
panel_monitor = all
panel_position = bottom center horizontal
panel_size = 100% 36
panel_margin = 0 0
panel_padding = 7 4 7
panel_background_id = 1
wm_menu = 1
panel_dock = 0
panel_layer = top
panel_items = T:C
rounded = 2
border_width = 1
background_color = $BG 100
border_color = $ACCENT 100
background_id = 1
taskbar_mode = single_desktop
taskbar_padding = 5 3 5
taskbar_background_id = 0
taskbar_active_background_id = 2
taskbar_name = 1
taskbar_name_font = Sans 9
taskbar_name_font_color = $FG 100
taskbar_name_active_font_color = $FG 100
taskbar_name_active_background_id = 2
taskbar_sort_order = none
taskbar_width = 0
taskbar_height = 28
rounded = 2
background_color = $ACTIVE 100
border_color = $ACCENT 100
background_id = 2
time1_format = %H:%M
time1_font = Sans Bold 9
time1_font_color = $FG 100
clock_padding = 8 0
clock_background_id = 0
clock_tooltip = %A, %d %B %Y
EOF
  cat > "$DEST/openbox/autostart" <<EOF
# ASTRAL $STYLE session startup
tint2 -c "$DEST/tint2/tint2rc" &
sleep 1
if command -v feh >/dev/null 2>&1; then
  feh --bg-fill "$DEST/wallpaper.svg"
fi
/usr/local/bin/astral-play-style-sound "$STYLE" startup >/dev/null 2>&1 &
EOF
  # Create an original palette wallpaper using a small local SVG.
  cat > "$DEST/wallpaper.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" width="1600" height="900" viewBox="0 0 1600 900">
<rect width="1600" height="900" fill="$BG"/>
<circle cx="1240" cy="210" r="330" fill="$ACCENT" opacity=".32"/>
<path d="M0 690 Q420 420 820 690 T1600 590 V900 H0Z" fill="$ACTIVE" opacity=".72"/>
<path d="M0 790 Q500 570 960 790 T1600 700 V900 H0Z" fill="$ACCENT" opacity=".38"/>
<text x="100" y="150" font-family="sans-serif" font-size="54" font-weight="bold" fill="$FG">ASTRAL $STYLE</text>
<text x="104" y="205" font-family="sans-serif" font-size="22" fill="$FG" opacity=".8">$LABEL</text>
</svg>
EOF
  cat > "/usr/share/xsessions/astral-$STYLE.desktop" <<EOF
[Desktop Entry]
Name=ASTRAL $STYLE
Comment=$LABEL
Exec=/usr/local/bin/astral-session $STYLE
TryExec=/usr/local/bin/astral-session
Type=Application
DesktopNames=ASTRAL
EOF
done
echo "Installed all 11 ASTRAL desktop sessions."
