# Agent setup

These tools are for an already-installed Omarchy / Hyprland desktop.

## Goal

Install Monitor Layout and Pointer Speed for the current user.

## Do

1. Clone `https://github.com/abhi152003/omarchy-desktop-tools.git` if it is not already present.
2. Run `./install.sh` from the repo root. No `sudo`.
3. Reload is handled by the installer. Then run `hyprctl configerrors` and fix anything it prints.
4. Confirm these exist and are executable:
   - `~/.local/bin/omarchy-monitor-layout`
   - `~/.local/bin/omarchy-pointer-speed`
5. Tell the user they can open:
   - Omarchy menu → Setup → Monitors → Arrange Displays
   - Omarchy menu → Setup → Input → Pointer Speed

## Do not

- Edit `/usr/share/omarchy/`
- Overwrite the user’s whole `~/.config/hypr/input.lua` or `monitors.lua`
- Reset Hyprland with `omarchy refresh hyprland` unless the user asked
- Commit or push from the user’s machine as part of install

## If install.sh cannot run

Copy the two scripts from `bin/` to `~/.local/bin/` and `chmod +x` them. Then:

- Append `share/hypr/window-rules.lua` to `~/.config/hypr/hyprland.lua` if the `org.omarchy.MonitorLayout` class is not already there.
- Merge keys from `share/omarchy/menu-entries.json` into `~/.config/omarchy/extensions/omarchy-menu.jsonc`.
- Run `hyprctl reload` and `hyprctl configerrors`.

## Dependencies

- `python3`
- GTK 4 + libadwaita (`gi.require_version("Gtk", "4.0")` and `Adw`)
- `hyprctl` (Hyprland session)
