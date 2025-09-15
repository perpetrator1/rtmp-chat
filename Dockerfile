FROM tiangolo/nginx-rtmp:latest

# Install ffmpeg and bash
RUN apt-get update && \
    apt-get install -y ffmpeg bash && \
    rm -rf /var/lib/apt/lists/*

# Copy nginx config
COPY nginx.conf /etc/nginx/nginx.conf

# Copy scripts
COPY scripts/ /usr/share/nginx/scripts/
RUN chmod +x /usr/share/nginx/scripts/*.sh
