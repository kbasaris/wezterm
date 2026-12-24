local wezterm = require 'wezterm'
local config = {}

-- Use the config builder if available (WezTerm v202601+ or nightly)
if wezterm.config_builder then
  config = wezterm.config_builder()
end

--------------------------------------------------------------------------------
-- APPEARANCE & FONTS
--------------------------------------------------------------------------------
config.font = wezterm.font_with_fallback {
  'Cascadia Mono', -- same font as Windows Terminal
  'Symbols Nerd Font',
}
config.line_height = 1.0
config.font_size = 11.0

-- Sleek dark theme tailored for code contrast
config.color_scheme = 'Catppuccin Mocha'
-- Windows Terminal's black instead of the scheme's dark blue
config.colors = { background = '#0C0C0C' }

-- Window padding and subtle styling
config.window_padding = {
  left = 0,
  right = 0,
  top = 0,
  bottom = 0,
}

config.window_decorations = 'RESIZE'
config.initial_cols = 160
config.initial_rows = 45
config.bold_brightens_ansi_colors = 'No'

--------------------------------------------------------------------------------
-- TAB BAR & UI BEHAVIOR
--------------------------------------------------------------------------------
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = true
config.show_tab_index_in_tab_bar = false

--------------------------------------------------------------------------------
-- PERFORMANCE & BEHAVIOR
--------------------------------------------------------------------------------
config.max_fps = 120
config.animation_fps = 60
config.freetype_load_target = 'Light'
config.window_close_confirmation = 'NeverPrompt'
config.scrollback_lines = 10000
config.enable_scroll_bar = false
config.enable_wayland = false
config.allow_square_glyphs_to_overflow_width = 'Always'
--------------------------------------------------------------------------------
-- DEFAULT SHELL
--------------------------------------------------------------------------------
  -- PowerShell 7
  config.default_prog = {
  'pwsh.exe', -- Store install; resolved via App Execution Alias in %LOCALAPPDATA%\Microsoft\WindowsApps
  '-NoLogo',
}

config.wsl_domains = {
  {
    name = 'WSL:Ubuntu',
    distribution = 'Ubuntu',
    username = 'root', -- Fixed from default_User to lowercase username
  },
}



--------------------------------------------------------------------------------
-- KEYBINDINGS
--------------------------------------------------------------------------------
config.leader = { key = 'a', mods = 'CTRL', timeout_milliseconds = 1000 }
config.keys = {
  -- Pane splitting with intuitive keys
  {
    key = '|',
    mods = 'LEADER|SHIFT',
    action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
  },
  {
    key = '-',
    mods = 'LEADER',
    action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' },
  },

  -- Pane navigation (Vim style)
  { key = 'h', mods = 'LEADER', action = wezterm.action.ActivatePaneDirection('Left') },
  { key = 'j', mods = 'LEADER', action = wezterm.action.ActivatePaneDirection('Down') },
  { key = 'k', mods = 'LEADER', action = wezterm.action.ActivatePaneDirection('Up') },
  { key = 'l', mods = 'LEADER', action = wezterm.action.ActivatePaneDirection('Right') },

  -- Pane resizing
  { key = 'H', mods = 'LEADER|SHIFT', action = wezterm.action.AdjustPaneSize { 'Left', 5 } },
  { key = 'J', mods = 'LEADER|SHIFT', action = wezterm.action.AdjustPaneSize { 'Down', 5 } },
  { key = 'K', mods = 'LEADER|SHIFT', action = wezterm.action.AdjustPaneSize { 'Up', 5 } },
  { key = 'L', mods = 'LEADER|SHIFT', action = wezterm.action.AdjustPaneSize { 'Right', 5 } },

  -- Tab management
  { key = 'c', mods = 'LEADER', action = wezterm.action.SpawnTab('CurrentPaneDomain') },
  { key = 'n', mods = 'LEADER', action = wezterm.action.ActivateTabRelative(1) },
  { key = 'p', mods = 'LEADER', action = wezterm.action.ActivateTabRelative(-1) },
  { key = 'x', mods = 'LEADER', action = wezterm.action.CloseCurrentPane { confirm = false } },

  { key = 'f', mods = 'LEADER', action = wezterm.action.ToggleFullScreen },
  -- Quick copy mode trigger
  { key = 'Space', mods = 'LEADER', action = wezterm.action.ActivateCopyMode },
}

return config