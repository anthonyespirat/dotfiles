#!/usr/bin/env bash
# Toggle Vesktop mute when Handy starts and stops recording.

sock=/run/user/$UID/vesktop.sock
recording=0

handy_recording() {
    local pid
    pid=$(pgrep -x handy | head -1) || return 1
    pactl -f json list source-outputs |
        jq -e --arg n "cpal-pulseaudio-$pid" 'any(.[]; .properties["application.name"] == $n)' >/dev/null
}

sync() {
    local now=0
    handy_recording && now=1
    ((now == recording)) && return
    recording=$now
    echo "run-shortcut toggleMute" | socat - "UNIX-CONNECT:$sock" 2>/dev/null
}

while read -r line; do
    [[ $line == *source-output* ]] && sync
done < <(pactl subscribe)
