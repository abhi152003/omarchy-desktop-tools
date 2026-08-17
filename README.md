# Omarchy desktop tools

Small GTK apps for [Omarchy](https://omarchy.org/) / Hyprland:

| App | What it does |
|---|---|
| **Monitor Layout** | Click Left / Right / Above / Below to place an external display |
| **Pointer Speed** | Sliders for trackpad and mouse speed |

They write only user config under `~/.config/`. They do not touch `/usr/share/omarchy/`.

## Install (human)

```bash
git clone https://github.com/abhi152003/omarchy-desktop-tools.git
cd omarchy-desktop-tools
./install.sh
```

Needs Python 3, GTK 4, and libadwaita. Omarchy already has those.

Then:

- Omarchy menu → **Setup → Monitors → Arrange Displays**
- Omarchy menu → **Setup → Input → Pointer Speed**
- or search **Monitor Layout** / **Pointer Speed** in the app launcher

## Install (tell your agent)

Paste this:

```
Clone https://github.com/abhi152003/omarchy-desktop-tools and run ./install.sh.
Do not edit /usr/share/omarchy/. After install, confirm hyprctl configerrors is empty.
```

Agents should also read [`AGENTS.md`](AGENTS.md).

## What install changes

- `~/.local/bin/omarchy-monitor-layout`
- `~/.local/bin/omarchy-pointer-speed`
- desktop entries in `~/.local/share/applications/`
- floating window rules appended to `~/.config/hypr/hyprland.lua` (once)
- menu entries in `~/.config/omarchy/extensions/omarchy-menu.jsonc`

`install.sh` is safe to run again.

## How the apps work

**Monitor Layout** writes `~/.config/hypr/monitors.lua`. The laptop stays at `0x0` so unplugging HDMI still works. The other screen is placed with `auto-left`, `auto-right`, `auto-up`, or `auto-down`.

**Pointer Speed** appends a managed block to `~/.config/hypr/input.lua`:

```lua
-- BEGIN omarchy-pointer-speed
hl.device({ name = "your-touchpad", sensitivity = 0.35 })
-- END omarchy-pointer-speed
```

Sensitivity is Hyprland’s range, `-1.0` to `1.0`. Other input settings are left alone.

## License

MIT
