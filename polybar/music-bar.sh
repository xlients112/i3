#!/bin/bash

STATE_DIR="$PREFIX/tmp/polybar_music"
mkdir -p "$STATE_DIR"

STATUS=$(playerctl status 2>/dev/null)
TITLE=$(playerctl metadata --format "{{ title }}" 2>/dev/null)
NOW=$(date +%s)

if [ -z "$TITLE" ]; then
    echo "●──────────"
    exit 0
fi

LAST_TITLE=$(cat "$STATE_DIR/title" 2>/dev/null)
ELAPSED=$(cat "$STATE_DIR/elapsed" 2>/dev/null)
LAST_TICK=$(cat "$STATE_DIR/tick" 2>/dev/null)

# Pastikan angka valid
ELAPSED=${ELAPSED:-0}
LAST_TICK=${LAST_TICK:-$NOW}

# Reset jika ganti lagu
if [ "$TITLE" != "$LAST_TITLE" ]; then
    ELAPSED=0
    LAST_TICK=$NOW
    echo "$TITLE" > "$STATE_DIR/title"
fi

# Hitung detik saat Playing
if [ "$STATUS" = "Playing" ]; then
    DIFF=$((NOW - LAST_TICK))
    ELAPSED=$((ELAPSED + DIFF))
fi

echo "$ELAPSED" > "$STATE_DIR/elapsed"
echo "$NOW" > "$STATE_DIR/tick"

# Skala 10 langkah (asumsi 210 detik per lagu)
FILLED=$(( (ELAPSED * 10 / 210) % 11 ))
EMPTY=$(( 10 - FILLED ))

LEFT=$([ "$FILLED" -gt 0 ] && printf "%0.s━" $(seq 1 $FILLED))
RIGHT=$([ "$EMPTY" -gt 0 ] && printf "%0.s─" $(seq 1 $EMPTY))

echo "${LEFT}●${RIGHT}"
