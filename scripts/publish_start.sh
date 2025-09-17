#!/bin/bash
set -e
. /usr/share/nginx/scripts/config.sh

echo "[publish_start.sh] OBS stream started, stopping fallback if any..." > /tmp/fallback.log

# Kill fallback if running
if [ -f "$offpidfi" ] && kill -0 $(cat "$offpidfi") 2>/dev/null; then
    kill -9 $(cat "$offpidfi") || true
    rm -f "$offpidfi"
fi

# Start pushing OBS live stream to YouTube
ffmpeg -re -i "$rtmpi" \
    -c:v libx264 -preset veryfast -tune zerolatency -maxrate 2500k -bufsize 5000k \
    -c:a aac -b:a 128k -ar 44100 \
    -f flv "$rtmpe" &
echo $! > "$onpidfi"
