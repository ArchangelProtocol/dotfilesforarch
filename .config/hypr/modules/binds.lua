---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal    = "kitty"
local fileManager = "thunar"
local menu        = "/home/elias/.config/rofi/launchers/type-2/launcher.sh"


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + W", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("/home/elias/.config/waybar/scripts/launch.sh"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + CTRL + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + CTRL + " .. key,      hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-----------------------------
---- CYBERPUNK RICE BINDS ----
-----------------------------
-- Super+F1 shows every shortcut on screen.
local rofiScripts = "/home/elias/.config/rofi/scripts/"
local hyprScripts = "/home/elias/.config/hypr/scripts/"

-- Menus
hl.bind(mainMod .. " + F1",  hl.dsp.exec_cmd(rofiScripts .. "keybinds.sh"))
hl.bind(mainMod .. " + BackSpace", hl.dsp.exec_cmd(rofiScripts .. "powermenu.sh"))
hl.bind(mainMod .. " + C",   hl.dsp.exec_cmd(rofiScripts .. "clipboard.sh"))
hl.bind(mainMod .. " + T",   hl.dsp.exec_cmd(rofiScripts .. "rices.sh"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("/home/elias/.config/rice/rice wallpaper"))
hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd(rofiScripts .. "windows.sh"))

-- Apps and tools
hl.bind(mainMod .. " + B",         hl.dsp.exec_cmd("librewolf"))
hl.bind(mainMod .. " + Escape",    hl.dsp.exec_cmd("kitty --class btop -e btop"))
hl.bind(mainMod .. " + L",         hl.dsp.exec_cmd(hyprScripts .. "lock.sh"))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -a"))
hl.bind(mainMod .. " + N",         hl.dsp.exec_cmd("dunstctl history-pop"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("dunstctl close-all"))

-- Screenshots (saved to ~/Pictures/Screenshots and copied)
hl.bind(mainMod .. " + A",         hl.dsp.exec_cmd(hyprScripts .. "screenshot.sh area"))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd(hyprScripts .. "screenshot.sh screen"))

-- Windows
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
for _, d in ipairs({ { "left", -40, 0 }, { "right", 40, 0 }, { "up", 0, -40 }, { "down", 0, 40 } }) do
    hl.bind(mainMod .. " + CTRL + " .. d[1],  hl.dsp.window.move({ direction = d[1] }))
    hl.bind(mainMod .. " + ALT + " .. d[1],   hl.dsp.window.resize({ x = d[2], y = d[3], relative = true }), { repeating = true })
end
