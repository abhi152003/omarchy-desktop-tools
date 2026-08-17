#!/usr/bin/env bash
# Install omarchy-desktop-tools for the current user.
# Safe to re-run. Does not need sudo.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${HOME}/.local/bin"
APP_DIR="${HOME}/.local/share/applications"
HYPR_LUA="${HOME}/.config/hypr/hyprland.lua"
MENU_JSONC="${HOME}/.config/omarchy/extensions/omarchy-menu.jsonc"

need() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "Missing dependency: $1" >&2
    exit 1
  }
}

need python3
need hyprctl

python3 - <<'PY'
import gi
gi.require_version("Gtk", "4.0")
gi.require_version("Adw", "1")
from gi.repository import Adw, Gtk
print("GTK4 + libadwaita OK")
PY

mkdir -p "$BIN_DIR" "$APP_DIR" "$(dirname "$MENU_JSONC")"

install -m 0755 "$ROOT/bin/omarchy-monitor-layout" "$BIN_DIR/omarchy-monitor-layout"
install -m 0755 "$ROOT/bin/omarchy-pointer-speed" "$BIN_DIR/omarchy-pointer-speed"
install -m 0644 "$ROOT/share/applications/omarchy-monitor-layout.desktop" "$APP_DIR/omarchy-monitor-layout.desktop"
install -m 0644 "$ROOT/share/applications/omarchy-pointer-speed.desktop" "$APP_DIR/omarchy-pointer-speed.desktop"

if [[ -f $HYPR_LUA ]] && ! grep -q 'org.omarchy.MonitorLayout' "$HYPR_LUA"; then
  {
    echo ""
    cat "$ROOT/share/hypr/window-rules.lua"
  } >>"$HYPR_LUA"
  echo "Added floating window rules to $HYPR_LUA"
fi

python3 - "$MENU_JSONC" "$ROOT/share/omarchy/menu-entries.json" <<'PY'
import json
import re
import sys
from pathlib import Path

menu_path = Path(sys.argv[1])
entries = json.loads(Path(sys.argv[2]).read_text())

if menu_path.exists():
    text = menu_path.read_text()
else:
    text = "{}\n"

# Strip // comments so we can merge JSONC.
stripped = re.sub(r"//.*?$", "", text, flags=re.M)
try:
    data = json.loads(stripped)
except json.JSONDecodeError as exc:
    raise SystemExit(f"Could not parse {menu_path}: {exc}") from exc

if not isinstance(data, dict):
    raise SystemExit(f"{menu_path} is not a JSON object")

data.update(entries)
menu_path.parent.mkdir(parents=True, exist_ok=True)
menu_path.write_text(json.dumps(data, indent=2) + "\n")
print(f"Updated {menu_path}")
PY

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$APP_DIR" >/dev/null 2>&1 || true
fi

hyprctl reload >/dev/null
errors="$(hyprctl configerrors || true)"
if [[ -n ${errors// } ]]; then
  echo "Hyprland reported config errors:" >&2
  echo "$errors" >&2
  exit 1
fi

echo
echo "Installed."
echo "  Arrange Displays:  omarchy-monitor-layout"
echo "  Pointer Speed:     omarchy-pointer-speed"
echo "  Or Omarchy menu -> Setup -> Monitors / Input"
echo
if ! printf '%s' ":$PATH:" | grep -q ":$BIN_DIR:"; then
  echo "Note: $BIN_DIR is not on PATH. Add it, or open the apps from the Omarchy menu."
fi
