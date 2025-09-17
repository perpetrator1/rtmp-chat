#!/bin/bash
echo "$(date): publish_stop.sh called" >> /tmp/fallback.log

if [ -f /tmp/fallback.pid ]; then
    kill $(cat /tmp/fallback.pid) && rm /tmp/fallback.pid
    echo "$(date): fallback ffmpeg stopped" >> /tmp/fallback.log
else
    echo "$(date): no fallback pid found" >> /tmp/fallback.log
fi