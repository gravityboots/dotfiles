#!/usr/bin/env bash
# ~/.local/bin/gamemode-toggle.sh  (noctalia v5)
#
#   gamemode-toggle.sh           toggle game mode (keybind)
#   gamemode-toggle.sh sync      re-apply the correct bars once (debugging)
#   gamemode-toggle.sh settle    sync now and again over ~4 s (after a monitor mode change)
#   gamemode-toggle.sh watch     daemon, start once from autostart.lua
#
# One rule decides which bar every monitor gets, and it is re-applied whenever
# anything changes (toggle, monitor plugged/unplugged, hyprctl reload, startup):
#   game mode off -> every monitor: normal bar
#   game mode on  -> every monitor: game bar
# Needs: noctalia, hyprctl, jq, socat (watch only), flock, and
# [bar.gamemode] enabled = true in the Noctalia config.

RUN="${XDG_RUNTIME_DIR:-/tmp}"
STATE="$RUN/gamemode.on"
PREV="$RUN/gamemode.prevprofile"
LOCK="$RUN/gamemode-bars.lock"
WATCH_LOCK="$RUN/gamemode-watch.lock"
BAR_NORMAL="default"
BAR_GAME="gamemode"

n() { noctalia msg "$@"; }
notify() { notify-send -u low -t 2000 "Game mode" "$1" 2>/dev/null; }

# Apply the rule above to every monitor that exists right now. Idempotent.
sync_bars() {
    (
        flock 9
        for mon in $(hyprctl -j monitors 2>/dev/null | jq -r '.[].name'); do
            if [ -e "$STATE" ]; then
                show="$BAR_GAME";   hide="$BAR_NORMAL"
            else
                show="$BAR_NORMAL"; hide="$BAR_GAME"
            fi
            n bar-hide "$hide" "$mon" >/dev/null 2>&1
            n bar-show "$show" "$mon" >/dev/null 2>&1
        done
    ) 9>"$LOCK"
}

# New outputs and reloads bring their bars up a moment late, so apply again.
settle_sync() {
    for d in 0.3 1 3; do
        sleep "$d"
        sync_bars
    done
}

toggle() {
    if [ ! -e "$STATE" ]; then
        touch "$STATE"
        notify "On"
        powerprofilesctl get > "$PREV" 2>/dev/null
        n power-set performance
        n desktop-widgets-hide
        n caffeine-enable               # no screen idle/lock while gaming
        n notification-dnd-set true     # no popups over the game
        hyprctl eval 'hl.config({
            animations = { enabled = false },
            general    = { gaps_in = 0, gaps_out = 0, border_size = 1 },
            decoration = { rounding = 0, dim_inactive = false,
                           blur = { enabled = false }, shadow = { enabled = false } },
        })'
    else
        rm -f "$STATE"
        hyprctl reload                  # restores the Lua config (drops the tweaks above)
        n desktop-widgets-show
        n caffeine-disable
        n notification-dnd-set false
        [ -s "$PREV" ] && n power-set "$(cat "$PREV")"
        rm -f "$PREV"
        notify "Off"
    fi
    sync_bars
    settle_sync &                       # catch bars that reappear after the reload
}

# Idle cost is zero: socat and the read loop just block on the Hyprland socket,
# no polling. Work only happens on a monitor/reload event, then ~3 short syncs.
watch() {
    exec 8>"$WATCH_LOCK"
    flock -n 8 || exit 0                # already running
    # wait for the Noctalia IPC instead of guessing a sleep (up to ~60 s)
    for ((i = 0; i < 300; i++)); do
        n status >/dev/null 2>&1 && break
        sleep 0.2
    done
    settle_sync &
    pending=""
    socat -u "UNIX-CONNECT:$RUN/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock" - |
    while read -r line; do
        case "$line" in
            monitoradded*|monitorremoved*|configreloaded*)
                # drop the previous burst's pending work (and its sleep) so events coalesce
                [ -n "$pending" ] && { pkill -P "$pending" 2>/dev/null; kill "$pending" 2>/dev/null; }
                settle_sync &
                pending=$!
                ;;
        esac
    done
}

case "${1:-toggle}" in
    toggle) toggle ;;
    sync)   sync_bars ;;
    settle) sync_bars; settle_sync ;;
    watch)  watch ;;
    *) echo "usage: ${0##*/} [toggle|sync|settle|watch]" >&2; exit 1 ;;
esac
