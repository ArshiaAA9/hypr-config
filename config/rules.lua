--############
--## RULES ###
--############

hl.window_rule({
    name = "windowrule-1",
    match = { class = "Spotify" },
    workspace = "1 silent",
})

hl.window_rule({
    name = "windowrule-2",
    match = { class = "org.wezfurlong.wezterm" },
    workspace = "2 silent",
})

hl.window_rule({
    name = "windowrule-3",
    match = { class = "firefox" },
    workspace = "3",
})

hl.window_rule({
    name = "windowrule-4",
    match = { class = "steam" },
    workspace = "4 silent",
})

hl.window_rule({
    name = "windowrule-5",
    match = { title = "Calculator" },
    float = true,
})

hl.window_rule({
    name = "windowrule-6",
    match = { initial_title = "Godot" },
    tile = true,
})

-- Ignore maximize requests from apps.
hl.window_rule({
    name = "windowrule-7",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
    name = "windowrule-8",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})

-- STEAM RELATED RULES
hl.window_rule({
    name = "windowrule-9",
    match = { title = "^(Dead Cells)$" },
    workspace = "4",
    fullscreen = true,
    tag = "+unfocused",
})

hl.window_rule({
    name = "windowrule-10",
    match = { class = "^steam_app_.*$" },
    workspace = "4",
    fullscreen = true,
    tag = "+unfocused",
})

hl.window_rule({
    name = "windowrule-11",
    match = { class = "^factorio.exe$" },
    workspace = "4",
    fullscreen = true,
})

-- Add tag "+unfocused" to any game title that should keep rendering unfocused
hl.window_rule({
    name = "windowrule-12",
    match = { tag = "unfocused" },
    render_unfocused = true,
})

-- CODING
hl.window_rule({
    name = "windowrule-13",
    match = { title = "raytracing" },
    float = true,
})

hl.window_rule({
    name = "windowrule-13b",
    match = { title = "sfml-project" },
    float = true,
})

hl.window_rule({
    name = "windowrule-14",
    match = { class = "org.qbittorrent.qBittorrent" },
    workspace = "5",
})

hl.window_rule({
    name = "windowrule-15",
    match = { title = "Steam" },
    workspace = "4 silent",
})

hl.window_rule({
    name = "windowrule-16",
    match = { class = "space war" },
    float = true,
})

hl.window_rule({
    name = "windowrule-17",
    match = { class = "ninjabrainbot-Main" },
    float = true,
    workspace = "4",
})

hl.window_rule({
    name = "windowrule-18",
    match = { class = "waywall" },
    workspace = "4",
})
