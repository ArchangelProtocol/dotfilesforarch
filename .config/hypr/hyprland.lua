------------------
---- MONITORS ----
------------------

---- See https://wiki.hypr.land/configuring/core/monitors/
-- hyprland-monitors.lua (Hyprland, three monitors)
-- Layout, left to right:
--   DP-1 (Dell, 60hz) | DP-2 (Samsung, 165hz) | HDMI-A-1 (Dell, rotated)
--
-- Positions are computed from each monitor's logical size, so the three
-- screens always touch edge to edge with no gap and no overlap.

-- Logical sizes in layout pixels (after rotation, the right one is 1080x1920)
local W, H = 1920, 1080           -- DP-1 and DP-2
local RW, RH = 1080, 1920         -- HDMI-A-1 after a 90 degree rotation

-- Vertically center the two landscape screens against the tall one
local y_landscape = (RH - H) // 2 -- 420

-- Left monitor (Dell U2212HM, max 60hz)
hl.monitor({
    output   = "DP-1",
    mode     = "1920x1080@60hz",
    position = "0x" .. y_landscape,
    scale    = "1",
})

-- Middle monitor (Samsung LS24AG32x, 165hz)
hl.monitor({
    output   = "DP-2",
    mode     = "1920x1080@164.96hz",
    position = W .. "x" .. y_landscape,
    scale    = "1",
})

-- Right monitor (Dell U2212HM on HDMI, rotated 90 degrees clockwise)
-- If the picture ends up upside down, change transform to 3.
hl.monitor({
    output    = "HDMI-A-1",
    mode      = "1920x1080@60hz",
    position  = (W * 2) .. "x0",
    scale     = "1",

    transform = 1,
})

-- Workspaces on DP-1 (left)
hl.workspace_rule({ workspace = "1", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "3", monitor = "DP-1", persistent = true })

-- Workspaces on DP-2 (middle, main)
hl.workspace_rule({ workspace = "4", monitor = "DP-2", persistent = true })
hl.workspace_rule({ workspace = "5", monitor = "DP-2", persistent = true })
hl.workspace_rule({ workspace = "6", monitor = "DP-2", persistent = true })
hl.workspace_rule({ workspace = "7", monitor = "DP-2", persistent = true })

-- Workspaces on HDMI-A-1 (right, vertical)
hl.workspace_rule({ workspace = "8",  monitor = "HDMI-A-1", persistent = true })
hl.workspace_rule({ workspace = "9",  monitor = "HDMI-A-1", persistent = true })
hl.workspace_rule({ workspace = "10", monitor = "HDMI-A-1", persistent = true })


--- CURSOR FIX -----
hl.config({
    cursor = {
        no_hardware_cursors = 1,
    },
})

require("modules.binds")
require("modules.autostart")
require("modules.env")
require("modules.decoration")
require("modules.theme")
require("modules.layout")
require("modules.misc")
require("modules.input")
require("modules.windowrules")


----------------
---- LAYERS ----
----------------

hl.config({
    layers = {
        allow_new_top_layers_over_existing_fullscreen = true, -- Set to false to make newly mapped top layers render below existing covering fullscreen window
    },
})