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
  background_opacity = 1,
  window_padding = {
    left = 0,
    right = 0,
    top = '5px',
    bottom = 0,
  },
  window_frame = {
    font = wezterm.font({
      family = 'JetBrainsMono Nerd Font Mono',
      weight = 'DemiBold',
    }),
    font_size = font.size + 0.5,
  }
}

function M.apply(config)
  config.color_scheme = 'Catppuccin Mocha'
  config.font = font.font
  config.font_size = font.size
  config.window_background_opacity = window.background_opacity
  config.window_padding = window.window_padding
  config.window_frame = window.window_frame
end

return M
