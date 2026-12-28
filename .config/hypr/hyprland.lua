--- CURSOR FIX -----
hl.config({
    cursor = {
        no_hardware_cursors = 1,
    },
})

require("modules.monitors")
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