local M = {}

local bell = {
  audible = 'Disabled',
}

function M.apply(config)
  config.audible_bell = bell.audible
end

return M
