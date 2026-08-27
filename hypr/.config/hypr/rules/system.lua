-- Floating windows
hl.window_rule({ match = { tag = "floating-window" }, float = true })
hl.window_rule({ match = { tag = "floating-window" }, center = true })
hl.window_rule({ match = { tag = "floating-window" }, size = { 900, 700 } })

hl.window_rule({ match = { class = "(org.omega.bluetui|org.omega.impala|org.omega.wiremix|org.omega.btop|org.omega.terminal|org.omega.bash|org.gnome.NautilusPreviewer|org.gnome.Evince|com.gabm.satty|Omega|About|TUI.float|imv|mpv)" }, tag =
"+floating-window" })
hl.window_rule({ match = { class = "(xdg-desktop-portal-gtk|sublime_text|DesktopEditors|org.gnome.Nautilus)", title = "^(Open.*Files?|Open [F|f]older.*|Save.*Files?|Save.*As|Save|All Files|.*wants to [open|save].*|[C|c]hoose.*)" }, tag =
"+floating-window" })
hl.window_rule({ match = { class = "org.gnome.Calculator" }, float = true })

