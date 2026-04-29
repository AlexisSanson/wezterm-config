local wezterm = require "wezterm"
local M = {}

local default_shell = {
  windows = { "C:\\WINDOWS\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" },
  linux = { "/usr/bin/bash" },
  macos = { "/bin/zsh" },
}

local function detected_os()
  local target = wezterm.target_triple
  if string.match(target, "windows") then
    return "windows"
  elseif string.match(target, "linux") then
    return "linux"
  elseif string.match(target, "apple") then
    return "macos"
  else
    return nil
  end
end

function M.apply_config(config)
  local os = detected_os()
  if os and default_shell[os] then
    config.default_prog = default_shell[os]
  end
end

return M
