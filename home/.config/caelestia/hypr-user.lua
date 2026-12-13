local home = os.getenv("HOME")

hl.on("hyprland.start", function()
    local cache_file = home .. "/.cache/caelestia-video-wallpaper/current_video"
    local f = io.open(cache_file, "r")
    if f then
        local video_path = f:read("*a")
        f:close()
        -- Remove trailing newline
        video_path = video_path:gsub("\n", "")
        if video_path ~= "" then
            -- We add a 2 second delay to let the desktop initialize, then launch mpvpaper
            hl.exec_cmd("sleep 2 && killall mpvpaper; killall -f mpvpaper-autopause 2>/dev/null; setsid mpvpaper -o 'no-audio --loop-playlist --hwdec=auto --vf=fps=8 --input-ipc-server=/tmp/mpvpaper-mpv-socket' -p '*' '" .. video_path .. "' > /dev/null 2>&1 &")
            hl.exec_cmd("setsid " .. home .. "/.config/hypr/scripts/mpvpaper-autopause.sh > /dev/null 2>&1 &")
        end
    end
end)

-- External HDMI monitor: zoom out to 0.85; ignored when unplugged
hl.monitor({
    output   = "HDMI-A-1",
    mode     = "preferred",
    position = "auto",
    scale    = 0.85,
})
