local wezterm = require 'wezterm'

local M = {}

local font = {
  size = 12,
  font = wezterm.font(
    'JetBrains Mono', {
      weight = 'Bold',
    }
  ),
}

local window = {
  background_opacity = 1
}

function M.apply(config)
  config.color_scheme = 'Catppuccin Mocha'
  config.font = font.font
  config.font_size = font.size
  config.window_background_opacity = window.background_opacity
end

return M
