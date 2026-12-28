--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/

-- Example window rules that are useful

-- local suppressMaximizeRule = 
hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Small utility windows float in the middle
hl.window_rule({
    name  = "float-utilities",
    match = { class = "^(org.pulseaudio.pavucontrol|lxpolkit|btop|qt6ct)$" },
    float  = true,
    center = true,
})

-- btop needs at least 80x24 characters, so give it a fixed size
hl.window_rule({
    name  = "btop-size",
    match = { class = "^btop$" },
    size  = "1000 760",
})

-- Frosted glass behind the bar, menus and notifications
for _, ns in ipairs({ "waybar", "rofi", "notifications", "waybar-volume" }) do
    hl.layer_rule({
        name  = "blur-" .. ns,
        match = { namespace = "^" .. ns .. "$" },
        blur  = true,
        ignore_alpha = 0.3,
    })
end
