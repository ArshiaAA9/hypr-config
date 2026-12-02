--################
--## AUTOSTART ###
--################

local vars = require("config.vars")

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper & waybar")
    hl.exec_cmd("kwalletd6")
    hl.exec_cmd(vars.terminal)
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("firefox & spotify & steam")
    hl.exec_cmd("wl-paste --watch cliphist store")
    -- hl.exec_cmd("wl-paste --type text --watch cliphist store")
    -- hl.exec_cmd("wl-paste --type image --watch cliphist store")
    -- hl.exec_cmd("nm-applet &")
end)
