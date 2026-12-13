-- Monitor wiki https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Example: output can be found with hyprctl monitors. Edit variables.lua for the monitor outputs instead of here directly
-- hl.monitor({
--     output    = MONITOR1,
--     mode      = "1920x1080@60",
--     position  = "0x0",
--     scale     = "1",
-- })

-- Laptop screen (always on)
hl.monitor({
    output    = MONITOR1,
    mode      = "1920x1080@144",
    position  = "auto",
    scale     = "1",
})

-- External HDMI monitor — only activates when plugged in; safe to leave here when disconnected
hl.monitor({
    output    = MONITOR2,
    mode      = "preferred",   -- auto-picks the monitor's native resolution
    position  = "auto",        -- Hyprland places it automatically to the right
    scale     = "0.8",         -- zoom out (2400x1350 logical space on 1920x1080)
})
