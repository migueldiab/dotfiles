#!/bin/bash

WALLPAPER_DIR="$HOME/SyncBox/Imágenes/Wallpapers/"

# Pick a random image
IMG=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) | shuf -n 1)

# Exit if no images are found
[ -z "$IMG" ] && exit 1

# Start new swaybg instance in the background
swaybg -i "$IMG" -m fill &
NEW_PID=$!

# Wait briefly for the new wallpaper to render, then kill older instances
sleep 0.5
pgrep -x swaybg | grep -v "$NEW_PID" | xargs -r kill
