---------------
---- INPUT ----
---------------

-- Answers from `rice-setup input`, if there are any
local configured, setup = pcall(require, "modules.local_input")
if not configured then
    setup = { kb_layout = "no", kb_options = "", natural_scroll = true, sensitivity = 0 }
end

hl.config({
    input = {
        kb_layout  = setup.kb_layout,
        kb_options = setup.kb_options,

        follow_mouse = 1,

        sensitivity = setup.sensitivity, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = setup.natural_scroll,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- Example per-device config
-- -- See https://wiki.hypr.land/configuring/core/devices/ for more
-- hl.device({
--     name        = "epic-mouse-v1",
--     sensitivity = -0.5,
-- })

