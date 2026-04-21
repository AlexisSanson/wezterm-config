local wezterm = require 'wezterm'
local config = wezterm.config_builder()

require('module.appearence').apply(config)
require('module.sound').apply(config)
require('module.keybind').apply(config)

return config
