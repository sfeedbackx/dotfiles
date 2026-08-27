-- Hyprland Lua config
-- See https://wiki.hypr.land/Configuring/Start/

require("colors")
require("system.monitors")
require("system.autostart")
require("system.env")
require("system.input")
require("system.look_feel")
require("bindings.all_binding")
require("windows")
require("rules.jetbrains")
require("rules.system")
require("rules.steam")
require("rules.browser")
require("rules.shell")

-- DMS / Matugen generated colors (overrides the mocha defaults above).
-- Remove this require to use the static palette from colors.lua.
--pcall(require, "dms.colors")
