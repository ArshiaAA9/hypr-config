-- MONITORS
hl.monitor {
  output = '',
  mode = '1920x1080@120',
  position = '0x0',
  scale = '1',
}

-- VARS / AUTOSTARTS (resolved from ~/.config/hypr/config/)
require 'config.vars'
require 'config.autostarts'

-- ENVIRONMENT VARIABLES
-- See https://wiki.hyprland.org/Configuring/Environment-variables/
hl.env('XCURSOR_SIZE', '24')
hl.env('HYPRCURSOR_SIZE', '24')
hl.env('TERM', 'wezterm')

-- ANIMATIONS
hl.curve('easeOutQuint', { type = 'bezier', points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve('easeInOutCubic', { type = 'bezier', points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve('linear', { type = 'bezier', points = { { 0, 0 }, { 1, 1 } } })
hl.curve('almostLinear', { type = 'bezier', points = { { 0.5, 0.5 }, { 0.75, 1.0 } } })
hl.curve('quick', { type = 'bezier', points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.animation { leaf = 'global', enabled = true, speed = 10, bezier = 'default' }
hl.animation { leaf = 'border', enabled = true, speed = 5.39, bezier = 'easeOutQuint' }
hl.animation { leaf = 'windows', enabled = true, speed = 4.79, bezier = 'easeOutQuint' }
hl.animation { leaf = 'windowsIn', enabled = true, speed = 4.1, bezier = 'easeOutQuint', style = 'popin 87%' }
hl.animation { leaf = 'windowsOut', enabled = true, speed = 1.49, bezier = 'linear', style = 'popin 87%' }
hl.animation { leaf = 'fadeIn', enabled = true, speed = 1.73, bezier = 'almostLinear' }
hl.animation { leaf = 'fadeOut', enabled = true, speed = 1.46, bezier = 'almostLinear' }
hl.animation { leaf = 'fade', enabled = true, speed = 3.03, bezier = 'quick' }
hl.animation { leaf = 'layers', enabled = true, speed = 3.81, bezier = 'easeOutQuint' }
hl.animation { leaf = 'layersIn', enabled = true, speed = 4, bezier = 'easeOutQuint', style = 'fade' }
hl.animation { leaf = 'layersOut', enabled = true, speed = 1.5, bezier = 'linear', style = 'fade' }
hl.animation { leaf = 'fadeLayersIn', enabled = true, speed = 1.79, bezier = 'almostLinear' }
hl.animation { leaf = 'fadeLayersOut', enabled = true, speed = 1.39, bezier = 'almostLinear' }
hl.animation { leaf = 'workspaces', enabled = true, speed = 1.94, bezier = 'almostLinear', style = 'fade' }
hl.animation { leaf = 'workspacesIn', enabled = true, speed = 1.21, bezier = 'almostLinear', style = 'fade' }
hl.animation { leaf = 'workspacesOut', enabled = true, speed = 1.94, bezier = 'almostLinear', style = 'fade' }

-- RULES / BINDS
require 'config.rules'
require 'config.binds'

hl.config {
  general = {
    gaps_in = 2,
    gaps_out = 5,
    border_size = 1,
    resize_on_border = true,
    col = {
      active_border = { colors = { 'rgba(33ccffee)', 'rgba(00ff99ee)' }, angle = 45 },
      inactive_border = 'rgba(595959aa)',
    },
    allow_tearing = true,
    layout = 'master',
  },
  debug = {
    disable_logs = false,
  },
  dwindle = {
    preserve_split = true,
  },
  master = {
    new_status = 'slave',
  },
  ecosystem = {
    no_update_news = true,
  },
  misc = {
    force_default_wallpaper = 0,
    disable_hyprland_logo = true,
    render_unfocused_fps = 20,
  },
  decoration = {
    rounding = 9,
    rounding_power = 2,
    active_opacity = 1.0,
    inactive_opacity = 1.0,
    dim_inactive = true,
    dim_strength = 0.08,
    shadow = {
      enabled = false,
      range = 1,
      render_power = 3,
      color = 'rgba(1a1a1aee)',
    },
    blur = {
      enabled = true,
      size = 3,
      passes = 1,
      vibrancy = 0.1696,
      new_optimizations = true,
      xray = false,
    },
  },
  animations = {
    enabled = true,
  },
  input = {
    kb_layout = 'us',
    repeat_rate = 30,
    repeat_delay = 350,
    follow_mouse = 2,
    sensitivity = -0.6,
    numlock_by_default = true,
    touchpad = {
      natural_scroll = false,
      disable_while_typing = true,
      drag_lock = true,
    },
  },
}
