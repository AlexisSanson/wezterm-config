local wezterm = require 'wezterm'
local config = wezterm.config_builder()

require('module.appearence').apply(config)

return config
