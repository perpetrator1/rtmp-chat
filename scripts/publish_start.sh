#!/bin/bash
set -e
. /usr/share/nginx/scripts/config.sh

echo "[publish_start.sh] OBS stream started, stopping fallback if any..." > /tmp/fallback.log

# Kill fallback if running
if [ -f "$offpidfi" ] && kill -0 $(cat "$offpidfi") 2>/dev/null; then
    kill -9 $(cat "$offpidfi") || true
    rm -f "$offpidfi"
fi

echo $! > "$onpidfi"