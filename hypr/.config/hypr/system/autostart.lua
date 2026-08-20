-- Autostart
-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
-- hl.exec_cmd() spawns an asynchronous process, so no need for `& disown`.

hl.on("hyprland.start", function()
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
	hl.exec_cmd("hyprpaper & quickshell & nm-applet & swaync & playerctld daemon & wl-paste --type text --watch cliphist store")

	-- Shell (quickshell): the one-and-only bar. Everything it needs ships in
	-- ~/.config/shell; its bin dir is scoped to the process so the shell-*
	-- helper binaries resolve without touching the user's global PATH.
	--hl.exec_cmd("PATH=/home/omeha/.config/shell/bin:$PATH quickshell -n -p /home/omeha/.config/shell")
end)
