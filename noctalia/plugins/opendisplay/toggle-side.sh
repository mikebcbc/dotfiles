#!/usr/bin/env bash
# Toggle OpenDisplay iPad side between auto-right and auto-left.
# Updates sender.toml (persists across reconnects) and moves any live od-*
# monitor immediately via Hyprland IPC without dropping the stream.

set -euo pipefail

CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/opendisplay/sender.toml"
REAL_CONFIG="$(readlink -f "$CONFIG" 2>/dev/null || printf '%s' "$CONFIG")"

current="auto-right"
if [[ -f "$REAL_CONFIG" ]]; then
    if grep -Eq '^[[:space:]]*position[[:space:]]*=[[:space:]]*"auto-left"' "$REAL_CONFIG"; then
        current="auto-left"
    fi
fi

if [[ "$current" == "auto-left" ]]; then
    next="auto-right"
    label="Right"
else
    next="auto-left"
    label="Left"
fi

if [[ -f "$REAL_CONFIG" ]] && grep -Eq '^[[:space:]]*position[[:space:]]*=' "$REAL_CONFIG"; then
    sed -i -E "s|^([[:space:]]*position[[:space:]]*=[[:space:]]*)\"[^\"]*\"|\1\"${next}\"|" "$REAL_CONFIG"
else
    mkdir -p "$(dirname "$REAL_CONFIG")"
    printf 'position = "%s"\n' "$next" >> "$REAL_CONFIG"
fi

# Reposition any live OpenDisplay virtual monitor immediately without reconnecting
if command -v hyprctl >/dev/null 2>&1 && command -v python3 >/dev/null 2>&1; then
    mon_info="$(hyprctl monitors -j 2>/dev/null | python3 -c '
import json, sys
try:
    mons = json.load(sys.stdin)
except Exception:
    sys.exit(0)
for m in mons:
    name = m.get("name", "")
    if name.startswith("od-"):
        w = m.get("width", 2732)
        h = m.get("height", 2048)
        rr = round(m.get("refreshRate", 60))
        scale = m.get("scale", 2)
        print(f"{name} {w}x{h}@{rr} {scale}")
        break
')"
    if [[ -n "$mon_info" ]]; then
        read -r od_name od_mode od_scale <<< "$mon_info"
        hyprctl eval "hl.monitor({ output = \"${od_name}\", mode = \"${od_mode}\", position = \"${next}\", scale = ${od_scale} })" >/dev/null 2>&1 || true
    fi
fi

if command -v notify-send >/dev/null 2>&1; then
    notify-send -a OpenDisplay -i video-display "OpenDisplay" "iPad side: ${label} (${next})"
fi
