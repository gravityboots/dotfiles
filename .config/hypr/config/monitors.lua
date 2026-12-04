-- monitors.lua
-- https://wiki.hypr.land/Configuring/Basics/Monitors/

---@module 'hl'

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "3840x2160@60",
    position = "auto",
    scale = 1.2
})

-- hl.monitor({
--     output = "HDMI-A-1",
--     mode = "2560x1080@75",
--     position = "auto",
--     scale = 1
-- })