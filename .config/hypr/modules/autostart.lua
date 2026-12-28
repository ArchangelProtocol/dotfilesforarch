-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("/home/elias/.config/waybar/scripts/launch.sh")
    hl.exec_cmd("lxpolkit") -- password prompts for graphical apps
    -- dunst (notifications) starts by itself on the first notification
    -- Clipboard history for Super+C
    hl.exec_cmd("command -v cliphist >/dev/null && wl-paste --type text --watch cliphist store")
    hl.exec_cmd("command -v cliphist >/dev/null && wl-paste --type image --watch cliphist store")
 end)