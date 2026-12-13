#!/usr/bin/env bash
# mpvpaper-autopause: Wallpaper Engine-style auto-pause for mpvpaper
# Pauses the video wallpaper whenever any window is focused,
# resumes when no windows are visible (empty desktop).

MPV_SOCKET="/tmp/mpvpaper-mpv-socket"
PAUSED=false

mpv_command() {
    python3 -c "
import socket, sys, json
try:
    s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    s.settimeout(1)
    s.connect('$MPV_SOCKET')
    cmd = json.dumps({'command': sys.argv[1:]}) + '\n'
    s.sendall(cmd.encode())
    s.close()
except:
    pass
" "$@"
}

pause_wallpaper() {
    if [ "$PAUSED" = false ]; then
        mpv_command set_property pause yes
        PAUSED=true
    fi
}

resume_wallpaper() {
    if [ "$PAUSED" = true ]; then
        mpv_command set_property pause no
        PAUSED=false
    fi
}

# Wait for mpvpaper to start
sleep 3

# Check if there are windows on the active workspace
check_and_set() {
    local window_count
    window_count=$(hyprctl clients -j 2>/dev/null | jq '[.[] | select(.workspace.id > 0 and .mapped == true and .hidden == false)] | length' 2>/dev/null)

    if [ -z "$window_count" ] || [ "$window_count" = "0" ]; then
        resume_wallpaper
    else
        # Check if active window exists (something is focused)
        local active
        active=$(hyprctl activewindow -j 2>/dev/null | jq -r '.address // empty' 2>/dev/null)
        if [ -n "$active" ] && [ "$active" != "null" ]; then
            pause_wallpaper
        else
            resume_wallpaper
        fi
    fi
}

# Initial check
check_and_set

# Listen to Hyprland events via socket2
SOCKET_PATH="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"

python3 -u -c "
import socket, sys
s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
s.connect('$SOCKET_PATH')
buf = b''
while True:
    data = s.recv(4096)
    if not data:
        break
    buf += data
    while b'\n' in buf:
        line, buf = buf.split(b'\n', 1)
        decoded = line.decode('utf-8', errors='replace')
        # Only emit events we care about
        if any(ev in decoded for ev in ['activewindow', 'closewindow', 'openwindow', 'movewindow', 'workspace', 'focusedmon', 'activespecial', 'fullscreen']):
            print(decoded, flush=True)
" | while IFS= read -r event; do
    check_and_set
done
