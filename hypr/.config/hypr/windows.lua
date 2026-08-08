-- Windows and workspaces
-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Ignore maximize requests from apps. You'll probably like this.
-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/ for more
hl.window_rule({
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Tag all windows for default opacity (apps can override with -default-opacity tag)
hl.window_rule({
    match = { class = ".*" },
    tag = "+default-opacity",
})

-- Apply default opacity after apps have had a chance to opt out
hl.window_rule({
    match = { tag = "default-opacity" },
    opacity = "1 1",
})

-- Fix some dragging issues with XWayland
-- hl.window_rule({ match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false }, no_focus = true })
-- hl.window_rule({ match = { xwayland = true }, no_blur = true, no_shadow = true })
-- hl.window_rule({ match = { xwayland = true }, no_blur = true, no_shadow = true, rounding = 0, border_size = 0 })

-- Fix some dragging issues with XWayland
hl.window_rule({
    name  = "xwayland-video-bridge-fixes",
    match = { class = "xwaylandvideobridge" },
    no_initial_focus = true,
    no_focus = true,
    no_anim = true,
    no_blur = true,
    max_size = { 1, 1 },
    opacity = "0.0 override",
})
