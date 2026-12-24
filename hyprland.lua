-- Moss Hollow — Misty Pine Slate / Olive Moss-to-Sage / Organic Drift
-- Omarchy 4.5+ theme-level presentation only.
local activeBorderColor = { colors = { "rgb(828D52)", "rgb(2D3B3A)" }, angle = 90 }
local inactiveBorderColor = { colors = { "rgb(56635F)", "rgb(263332)" }, angle = 90 }
local shadowColor = "rgba(1F2928CC)"
local shellSurfaces = "^(omarchy-bar|omarchy-menu|omarchy-image-selector|omarchy-emojis|omarchy-clipboard|omarchy-keyboard-panel|omarchy-notifications|omarchy-osd|omarchy-polkit|omarchy-reminders|omarchy-network-qr|omarchy-network-speedtest|omarchy-disk-speedtest|omarchy-speed-test)$"

hl.config({
  general = {
    col = { active_border = activeBorderColor, inactive_border = inactiveBorderColor },
    border_size = 2,
    gaps_in = 8,
    gaps_out = 14,
  },
  group = {
    col = {
      border_active = activeBorderColor,
      border_inactive = inactiveBorderColor,
      border_locked_active = "rgb(DBBC7F)",
      border_locked_inactive = inactiveBorderColor,
    },
  },
  decoration = {
    rounding = 8,
    rounding_power = 2,
    dim_strength = 0.14,
    blur = {
      enabled = true,
      size = 7,
      passes = 2,
      noise = 0.02,
      contrast = 0.94,
      brightness = 0.88,
      vibrancy = 0.12,
      vibrancy_darkness = 0.65,
      ignore_opacity = true,
    },
    shadow = {
      enabled = true,
      color = shadowColor,
      range = 18,
      render_power = 4,
      offset = "2 2",
    },
  },
})

hl.curve("mossDrift", { type = "bezier", points = { { 0.22, 0.95 }, { 0.36, 1.0 } } })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.2, bezier = "mossDrift", style = "popin 90%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3.0, bezier = "easeInOutCubic", style = "popin 95%" })
hl.animation({ leaf = "border", enabled = true, speed = 4.5, bezier = "mossDrift" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4.4, bezier = "mossDrift", style = "slide" })

hl.layer_rule({
  name = "moss-hollow-shell-blur",
  match = { namespace = shellSurfaces },
  blur = true,
  blur_popups = true,
  ignore_alpha = 0.18,
})
