--##################
--## KEYBINDINGS ###
--##################

local vars = require("config.vars")
local mainMod = "SUPER" -- "Windows" key as main modifier

-- Launchers
hl.bind("CTRL + ALT + T", hl.dsp.exec_cmd(vars.terminal))
hl.bind(mainMod .. " + 3", hl.dsp.exec_cmd(vars.browser))
hl.bind(mainMod .. " + 2", hl.dsp.exec_cmd(vars.fileManager))
hl.bind(mainMod .. " + 1", hl.dsp.exec_cmd("spotify"))
hl.bind(mainMod .. " + code:49", hl.dsp.exec_cmd(vars.menu .. " -show drun -config ~/.config/rofi/drun.rasi"))

hl.bind(mainMod .. " + home", hl.dsp.exec_cmd(vars.lock))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("pkill waybar && hyprctl dispatch exec waybar"))
hl.bind("F11", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + p", hl.dsp.exec_cmd("hyprshot -m output -o ~/screenshots/"))
hl.bind(mainMod .. " + o", hl.dsp.exec_cmd("hyprshot -m region -o ~/screenshots/"))
hl.bind(mainMod .. " + F9", hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle-audio-ouput.sh"))
hl.bind(mainMod .. " + y", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))

-- Change focused window
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))
hl.bind("ALT + CTRL + h", hl.dsp.focus({ direction = "left" }))
hl.bind("ALT + CTRL + l", hl.dsp.focus({ direction = "right" }))

-- Move current workspace to another monitor
hl.bind("ALT + Prior", function()
    local w = hl.get_active_workspace()
    if not w then return end
    hl.dispatch(hl.dsp.workspace.move({ workspace = w.id, monitor = "HDMI-A-1" }))
end)
hl.bind("ALT + Next", function()
    local w = hl.get_active_workspace()
    if not w then return end
    hl.dispatch(hl.dsp.workspace.move({ workspace = w.id, monitor = "eDP-1" }))
end)

-- Next / previous workspace
hl.bind("ALT + CTRL + k", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("ALT + CTRL + j", hl.dsp.focus({ workspace = "e-1" }))

-- Switch to workspace (ALT + n) / move window to workspace (ALT + SHIFT + n)
for i = 1, 10 do
    local key = tostring(i % 10) -- workspace 10 is on key 0
    hl.bind("ALT + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind("ALT + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Volume / mic / brightness (check key names using wev)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86Calculator", hl.dsp.exec_cmd("ddcutil --bus=5 --sleep-multiplier=0.05 setvcp 10 + 10"), { locked = true, repeating = true })
hl.bind("XF86Explorer", hl.dsp.exec_cmd("ddcutil --bus=5 --sleep-multiplier=0.05 setvcp 10 - 10"), { locked = true, repeating = true })

-- Media (requires playerctl)
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Alt-tab style window cycling
hl.bind("ALT + Tab", hl.dsp.window.cycle_next({ next = true }))
hl.bind("ALT + Tab", hl.dsp.window.bring_to_top())
hl.bind("ALT + SHIFT + Tab", hl.dsp.window.cycle_next({ prev = true }))
hl.bind("ALT + SHIFT + Tab", hl.dsp.window.bring_to_top())
