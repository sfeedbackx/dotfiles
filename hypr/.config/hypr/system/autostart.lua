-- Autostart
-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
-- hl.exec_cmd() spawns an asynchronous process, so no need for `& disown`.

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("waybar & hyprpaper & swaync & playerctld daemon & wl-paste --type text --watch cliphist store")
end)
