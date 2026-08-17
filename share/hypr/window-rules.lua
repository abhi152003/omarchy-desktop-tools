-- Floating windows for omarchy-desktop-tools.
-- install.sh appends this once to ~/.config/hypr/hyprland.lua
o.window({ class = "org.omarchy.MonitorLayout" }, {
  float = true,
  center = true,
  size = { 540, 440 },
})
o.window({ class = "org.omarchy.PointerSpeed" }, {
  float = true,
  center = true,
  size = { 540, 380 },
})
