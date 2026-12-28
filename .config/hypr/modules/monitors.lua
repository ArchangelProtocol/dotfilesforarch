------------------
---- MONITORS ----
------------------

---- See https://wiki.hypr.land/configuring/core/monitors/

-- A layout saved by `rice-setup monitors` replaces everything below
local configured, setup = pcall(require, "modules.local_monitors")
if configured then
    -- Screens that are not in the layout, such as a projector
    hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
    for _, rule in ipairs(setup.monitors) do hl.monitor(rule) end
    for _, rule in ipairs(setup.workspaces) do hl.workspace_rule(rule) end
    return
end

-- hyprland-monitors.lua (Hyprland, three monitors)
-- Layout, left to right:
--   LEFT (Dell, 60hz) | MIDDLE (Samsung, 165hz) | RIGHT (Dell, rotated)
--
-- Positions are computed from each monitor's logical size, so the three
-- screens always touch edge to edge with no gap and no overlap.

-- Screens are matched by model + serial, not by port name: names like DP-1
-- change when another GPU (e.g. the integrated one) is enabled or disabled.
-- The serials live in modules/local.lua, which git ignores. Without that file
-- the port names below are used.
local found, screens = pcall(require, "modules.local")
if not found then
    screens = { LEFT = "DP-1", MIDDLE = "DP-2", RIGHT = "HDMI-A-1" }
end
local LEFT, MIDDLE, RIGHT = screens.LEFT, screens.MIDDLE, screens.RIGHT

-- Logical sizes in layout pixels (after rotation, the right one is 1080x1920)
local W, H = 1920, 1080           -- LEFT and MIDDLE
local RW, RH = 1080, 1920         -- RIGHT after a 90 degree rotation

-- Vertically center the two landscape screens against the tall one
local y_landscape = (RH - H) // 2 -- 420

-- Left monitor (Dell U2212HM, max 60hz)
hl.monitor({
    output   = LEFT,
    mode     = "1920x1080@60hz",
    position = "0x" .. y_landscape,
    scale    = "1",
})

-- Middle monitor (Samsung LS24AG32x, 165hz)
hl.monitor({
    output   = MIDDLE,
    mode     = "1920x1080@164.96hz",
    position = W .. "x" .. y_landscape,
    scale    = "1",
})

-- Right monitor (Dell U2212HM on HDMI, rotated 90 degrees clockwise)
-- If the picture ends up upside down, change transform to 3.
hl.monitor({
    output    = RIGHT,
    mode      = "1920x1080@60hz",
    position  = (W * 2) .. "x0",
    scale     = "1",

    transform = 1,
})

-- Workspaces on LEFT (left)
hl.workspace_rule({ workspace = "1", monitor = LEFT, persistent = true })
hl.workspace_rule({ workspace = "2", monitor = LEFT, persistent = true })
hl.workspace_rule({ workspace = "3", monitor = LEFT, persistent = true })

-- Workspaces on MIDDLE (middle, main)
hl.workspace_rule({ workspace = "4", monitor = MIDDLE, persistent = true })
hl.workspace_rule({ workspace = "5", monitor = MIDDLE, persistent = true })
hl.workspace_rule({ workspace = "6", monitor = MIDDLE, persistent = true })
hl.workspace_rule({ workspace = "7", monitor = MIDDLE, persistent = true })

-- Workspaces on RIGHT (right, vertical)
hl.workspace_rule({ workspace = "8",  monitor = RIGHT, persistent = true })
hl.workspace_rule({ workspace = "9",  monitor = RIGHT, persistent = true })
hl.workspace_rule({ workspace = "10", monitor = RIGHT, persistent = true })
