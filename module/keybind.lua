local wezterm = require 'wezterm'
local action = wezterm.action

local M = {}

local leader = { key='a', mods='CTRL', timeout_milliseconds=1000 }

----------
-- PANE --
----------

local currentPane = { domain='CurrentPaneDomain' }

-- splitting (tmux-like, sans SHIFT)
local pane_split_h = { key='-', mods='LEADER', action=action.SplitVertical(currentPane) }
local pane_split_v = { key='\\', mods='LEADER', action=action.SplitHorizontal(currentPane) }

local pane_close = { key='x', mods='LEADER', action=action.CloseCurrentPane { confirm=false } }

-- navigation (tmux/vim)
local pane_go_left  = { key='h', mods='LEADER', action=action.ActivatePaneDirection('Left') }
local pane_go_down  = { key='j', mods='LEADER', action=action.ActivatePaneDirection('Down') }
local pane_go_up    = { key='k', mods='LEADER', action=action.ActivatePaneDirection('Up') }
local pane_go_right = { key='l', mods='LEADER', action=action.ActivatePaneDirection('Right') }

-- navigation rapide (optionnel, sans leader)
local pane_go_left_fast  = { key='h', mods='CTRL', action=action.ActivatePaneDirection('Left') }
local pane_go_down_fast  = { key='j', mods='CTRL', action=action.ActivatePaneDirection('Down') }
local pane_go_up_fast    = { key='k', mods='CTRL', action=action.ActivatePaneDirection('Up') }
local pane_go_right_fast = { key='l', mods='CTRL', action=action.ActivatePaneDirection('Right') }

-- resize panes (très utile)
local resize_left  = { key='LeftArrow',  mods='LEADER', action=action.AdjustPaneSize { 'Left', 5 } }
local resize_right = { key='RightArrow', mods='LEADER', action=action.AdjustPaneSize { 'Right', 5 } }
local resize_up    = { key='UpArrow',    mods='LEADER', action=action.AdjustPaneSize { 'Up', 5 } }
local resize_down  = { key='DownArrow',  mods='LEADER', action=action.AdjustPaneSize { 'Down', 5 } }

-- rotate panes (optionnel)
local pane_rotate_cw  = { key='o', mods='LEADER', action=action.RotatePanes 'Clockwise' }
local pane_rotate_ccw = { key='o', mods='LEADER|SHIFT', action=action.RotatePanes 'CounterClockwise' }

-- zoom (tmux-like)
local pane_zoom = { key='z', mods='LEADER', action=action.TogglePaneZoomState }

---------
-- TAB --
---------

local new_tab = { key='c', mods='LEADER', action=action.SpawnTab 'CurrentPaneDomain' }
local next_tab = { key='n', mods='LEADER', action=action.ActivateTabRelative(1) }
local prev_tab = { key='p', mods='LEADER', action=action.ActivateTabRelative(-1) }

------------
-- WINDOW --
------------

-- vraie nouvelle fenêtre (comportement différent de tmux)
local new_window = { key='N', mods='LEADER|SHIFT', action=action.SpawnWindow }
local rename_tab = { key=',', mods='LEADER', action=action.PromptInputLine {
  description = 'Rename tab (leave empty to reset)',
  action = wezterm.action_callback(function (window, _, line)
    if line and #line > 0 then
      window:active_tab():set_title(line)
    end
  end),
  }
}

----------
-- MISC --
----------

-- copy mode (tmux-like)
local copy_mode = { key='[', mods='LEADER', action=action.ActivateCopyMode }

-- reload config (indispensable)
local reload = { key='r', mods='LEADER', action=action.ReloadConfiguration }

function M.apply(config)
  config.leader = leader

  config.keys = {
    -- splits
    pane_split_h,
    pane_split_v,
    pane_close,

    -- navigation
    pane_go_left,
    pane_go_right,
    pane_go_down,
    pane_go_up,

    -- navigation rapide
    -- not pratical...
    -- pane_go_left_fast,
    -- pane_go_right_fast,
    -- pane_go_down_fast,
    -- pane_go_up_fast,

    -- resize
    resize_left,
    resize_right,
    resize_up,
    resize_down,

    -- rotate / zoom
    pane_rotate_cw,
    pane_rotate_ccw,
    pane_zoom,

    -- tabs
    new_tab,
    next_tab,
    prev_tab,

    -- window
    new_window,
    rename_tab,

    -- misc
    copy_mode,
    reload,
  }
end

return M
