-- Monitors
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@144.15Hz",
    position = "0x0",
    scale    = "1",
})

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1680x1050@59.95Hz",
    position = "1920x0",
    scale    = "1",
})

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

-- hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@59.94Hz", position = "1920x0", scale = "1" })
-- hl.monitor({ output = "eDP-1", disabled = true })
