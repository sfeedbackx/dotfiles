-- Keybindings
-- See https://wiki.hypr.land/Configuring/Basics/Binds/ for more

-- Programs
local terminal    = "kitty"
local fileManager = "thunar"
local menu        = "rofi -show drun"

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds
hl.bind(mainMod .. " + return",        hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C",             hl.dsp.window.close())
-- uwsm session: use `uwsm stop` instead of the raw `exit` dispatcher
hl.bind(mainMod .. " + M",             hl.dsp.exit())
hl.bind(mainMod .. " + X",             hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + E",             hl.dsp.exec_cmd("~/.local/bin/wofi-emoji"))
hl.bind(mainMod .. " + V",             hl.dsp.exec_cmd("~/.local/bin/rofi-clip"))
hl.bind(mainMod .. " + P",             hl.dsp.exec_cmd("rofi -show power-menu -modi power-menu:~/.local/bin/rofi-power-menu"))
hl.bind(mainMod .. " + space",         hl.dsp.exec_cmd(menu))

-- hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))

hl.bind(mainMod .. " + SHIFT + R",     hl.dsp.exec_cmd("hyprctl reload"))

hl.bind(mainMod .. " + SHIFT + O",     hl.dsp.exec_cmd("~/.local/bin/disableidle"))
hl.bind(mainMod .. " + O",             hl.dsp.exec_cmd("~/.local/bin/enableidle"))
hl.bind(mainMod .. " + ALT + L",     hl.dsp.exec_cmd("hyprlock"))

hl.bind("Print",                       hl.dsp.exec_cmd("hyprshot -m window"))
hl.bind("CTRL + Print",                hl.dsp.exec_cmd("hyprshot -m region"))
hl.bind("SHIFT + Print",               hl.dsp.exec_cmd("hyprshot --clipboard-only -m region"))
hl.bind(mainMod .. " + SHIFT + T",     hl.dsp.exec_cmd("~/.local/bin/capture"))

hl.bind(mainMod .. " + SHIFT + P",     hl.dsp.window.pseudo()) -- dwindle

hl.bind(mainMod .. " + F",             hl.dsp.window.fullscreen()) -- dwindle
-- hl.bind(mainMod .. " + W", hl.dsp.group.toggle()) -- dwindle
hl.bind(mainMod .. " + SHIFT + V",     hl.dsp.window.float({ action = "toggle" }))

hl.bind(mainMod .. " + SHIFT + W",     hl.dsp.exec_cmd("pkill quickshell ; ~/.config/quickshell/run.sh & disown"))
--hl.bind(mainMod .. " + SHIFT + K",     hl.dsp.exec_cmd("pkill waybar"))

-- App shortcuts
hl.bind(mainMod .. " + SHIFT + B",     hl.dsp.exec_cmd("~/.local/bin/omega-launch-browser"))

-- TUI shortcuts
hl.bind(mainMod .. " + CTRL + W",      hl.dsp.exec_cmd("~/.local/bin/omega-launch-wifi"))
hl.bind(mainMod .. " + CTRL + A",      hl.dsp.exec_cmd("~/.local/bin/omega-launch-audio"))
hl.bind(mainMod .. " + CTRL + B",      hl.dsp.exec_cmd("~/.local/bin/omega-launch-bluetooth"))
hl.bind(mainMod .. " + CTRL + T",      hl.dsp.exec_cmd("~/.local/bin/omega-launch-or-focus-tui btop"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",          hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right",         hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",            hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",          hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + H",             hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L",             hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K",             hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J",             hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [1-9]
hl.bind(mainMod .. " + ampersand",     hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + eacute",        hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + quotedbl",      hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + apostrophe",    hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + parenleft",     hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + minus",         hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + egrave",        hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + underscore",    hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + ccedilla",      hl.dsp.focus({ workspace = 9 }))
hl.bind(mainMod .. " + agrave",        hl.dsp.focus({ workspace = 10 }))

-- Move active window to a workspace with mainMod + SHIFT + [1-9]
hl.bind(mainMod .. " + SHIFT + ampersand",     hl.dsp.window.move({ workspace = 1 }))
hl.bind(mainMod .. " + SHIFT + eacute",        hl.dsp.window.move({ workspace = 2 }))
hl.bind(mainMod .. " + SHIFT + quotedbl",      hl.dsp.window.move({ workspace = 3 }))
hl.bind(mainMod .. " + SHIFT + apostrophe",    hl.dsp.window.move({ workspace = 4 }))
hl.bind(mainMod .. " + SHIFT + parenleft",     hl.dsp.window.move({ workspace = 5 }))
hl.bind(mainMod .. " + SHIFT + minus",         hl.dsp.window.move({ workspace = 6 }))
hl.bind(mainMod .. " + SHIFT + egrave",        hl.dsp.window.move({ workspace = 7 }))
hl.bind(mainMod .. " + SHIFT + underscore",    hl.dsp.window.move({ workspace = 8 }))
hl.bind(mainMod .. " + SHIFT + ccedilla",      hl.dsp.window.move({ workspace = 9 }))
hl.bind(mainMod .. " + SHIFT + agrave",        hl.dsp.window.move({ workspace = 10 }))

-- Example special workspace (scratchpad)
-- hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(mainMod .. " + W",             hl.dsp.workspace.toggle_special("")) -- dwindle
hl.bind(mainMod .. " + SHIFT + C",     hl.dsp.window.move({ workspace = "special" }))
hl.bind(mainMod .. " + N",             hl.dsp.workspace.toggle_special("notes"))
hl.bind(mainMod .. " + SHIFT + N",     hl.dsp.window.move({ workspace = "special:notes" }))
--hl.bind(mainMod .. " + SHIFT + H",     hl.dsp.workspace.toggle_special("chat"))
hl.bind(mainMod .. " + ALT + H",       hl.dsp.window.move({ workspace = "special:chat" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down",    hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",      hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272",     hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273",     hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",         hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause",        hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",         hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",         hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Global binds
hl.bind("SUPER + F6",            hl.dsp.pass({ window = "class:^discord$" }))

-- Turn the active window into/out of a tabbed group
hl.bind(mainMod .. " + G", hl.dsp.group.toggle())

-- Cycle between tabs in the current group
hl.bind(mainMod .. " + S", hl.dsp.group.next())
hl.bind(mainMod .. " + Q", hl.dsp.group.prev())

-- Move the focused window into a group in a given direction
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ into_group = "l" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ into_group = "r" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ into_group = "u" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ into_group = "d" }))

-- Pull the focused window back out of its group
hl.bind(mainMod .. " + SHIFT + O", hl.dsp.window.move({ out_of_group = true }))

-- Lock a group so new windows don't get auto-absorbed into it
hl.bind(mainMod .. " +SHIFT + G", hl.dsp.group.lock())

