#!/bin/bash
TITLE=$(playerctl metadata --format "{{ title }}" 2>/dev/null)
ARTIST=$(playerctl metadata --format "{{ artist }}" 2>/dev/null)

if [ -n "$ARTIST" ]; then
    TEXT="  $TITLE - $ARTIST"
else
    TEXT="  $TITLE"
fi

echo "$TEXT" | cut -c 1-30
