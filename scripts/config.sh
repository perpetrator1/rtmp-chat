#!/bin/bash
# Full path to fallback video
offfi="/usr/share/nginx/fallback/fallback.mp4"

# Stream secret (OBS stream key)
secret="test"

# YouTube RTMP endpoint
rtmpe="rtmp://a.rtmp.youtube.com/live2/4uwv-zp2f-ubm1-kut4-da2b"

# Local RTMP ingest from OBS
rtmpi="rtmp://127.0.0.1/live/$secret"

# Working directory for PID files
wd=/tmp/streamfallback
mkdir -p "$wd"

# PID files
offpidfi=$wd/offline_pid
onpidfi=$wd/online_pid
