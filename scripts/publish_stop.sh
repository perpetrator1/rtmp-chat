#!/bin/bash
set -e
. /usr/share/nginx/scripts/config.sh

echo "[publish_stop.sh] OBS stream stopped, starting fallback..." > /tmp/fallback.log

# Kill live stream if running
if [ -f "$onpidfi" ] && kill -0 $(cat "$onpidfi") 2>/dev/null; then
    kill -9 $(cat "$onpidfi") || true
    rm -f "$onpidfi"
fi

# Start looping fallback video to YouTube
ffmpeg -stream_loop -1 -re -i "$offfi" \
    -c:v libx264 -preset veryfast -tune zerolatency -maxrate 2500k -bufsize 5000k \
    -c:a aac -b:a 128k -ar 44100 \
    -f flv "$rtmpe" &
echo $! > "$offpidfi"
