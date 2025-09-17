#!/bin/bash
echo "$(date): publish_start.sh called" >> /tmp/fallback.log

FALLBACK_VIDEO="/usr/share/nginx/fallback/fallback.mp4"
RTMP_URL="rtmp://localhost/out/fallback"

/usr/bin/ffmpeg -re -stream_loop -1 -i "$FALLBACK_VIDEO" -c:v libx264 -c:a aac -f flv "$RTMP_URL" &
echo $! > /tmp/fallback.pid
echo "$(date): fallback ffmpeg started with PID $(cat /tmp/fallback.pid)" >> /tmp/fallback.log