-- Goryu: compositor styling for Omarchy 4.6+ (Hyprland Lua config).
-- Border colors match hyprland_*_border in colors.toml: a dragon curled round
-- the window, burning head first, tail fading into the ink.
local border = {
  active = { colors = { "rgba(e5533dff)", "rgba(e58c4fcc)", "rgba(64727a55)", "rgba(2f383c33)" }, angle = 45 },
  inactive = "rgba(2f383c88)",
}

hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 10,
    border_size = 2,
    col = {
      active_border = border.active,
      inactive_border = border.inactive,
    },
  },
  group = {
    col = {
      border_active = border.active,
      border_inactive = border.inactive,
    },
  },
  decoration = {
    rounding = 6,
    rounding_power = 3,
    -- Ink bleeding out around the sheet.
    shadow = {
      enabled = true,
      render_power = 3,
      range = 30,
      color = "rgba(030506d0)",
      color_inactive = "rgba(03050670)",
    },
    -- Mist, so the dragon still shows through what lies on top of it.
    blur = {
      enabled = true,
      size = 8,
      passes = 3,
      ignore_opacity = true,
      noise = 0.02,
      contrast = 1.04,
      brightness = 0.84,
      vibrancy = 0.22,
      vibrancy_darkness = 0.0,
    },
  },
})

-- Terminals, Files and the other apps Omarchy tags as transparent: solid when
-- focused, a little see-through when not. The same value for all of them.
o.window({ tag = "transparent-window" }, { opacity = "1 0.9" })

-- Blur behind the shell's translucent surfaces (see shell.toml).
hl.layer_rule({ match = { namespace = "^omarchy-bar$" }, blur = true, blur_popups = true, ignore_alpha = 0.3 })
hl.layer_rule({
  match = {
    namespace = "^(omarchy-menu|omarchy-notifications|omarchy-osd|omarchy-polkit|omarchy-reminders|omarchy-clipboard|omarchy-emojis|omarchy-image-selector|omarchy-keyboard-panel|omarchy-network-qr|omarchy-dock|omarchy-dock-apps)$",
  },
  blur = true,
  ignore_alpha = 0.3,
})

-- The dragon swims once round the window that gets focus, then rests.
hl.curve("goryu_coil", { type = "bezier", points = { { 0.22, 0.9 }, { 0.2, 1 } } })
hl.animation({ leaf = "borderangle", enabled = true, speed = 14, bezier = "goryu_coil", style = "once" })

-- Workspaces move like a brush: a fast pull, then a long soft lift.
hl.curve("goryu_brush", { type = "bezier", points = { { 0.12, 0.92 }, { 0.10, 1 } } })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "goryu_brush", style = "slide" })
