-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")
    -- awww remembers pictures by port name, so a renamed port (DP-1 -> DP-2) would stay black.
    -- Wait up to 10s for the daemon, then set the picked wallpaper on every monitor.
    hl.exec_cmd("for i in $(seq 40); do awww query >/dev/null 2>&1 && break; sleep 0.25; done; /home/elias/.config/rice/rice wallpaper show")
    hl.exec_cmd("/home/elias/.config/waybar/scripts/launch.sh")
    hl.exec_cmd("lxpolkit") -- password prompts for graphical apps
    -- dunst (notifications) starts by itself on the first notification
    -- Clipboard history for Super+C
    hl.exec_cmd("command -v cliphist >/dev/null && wl-paste --type text --watch cliphist store")
    hl.exec_cmd("command -v cliphist >/dev/null && wl-paste --type image --watch cliphist store")
 end)