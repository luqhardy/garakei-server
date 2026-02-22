#!/bin/bash

echo "Watchdog started. Monitoring server every 60 seconds..."

while true; do
    # 1. Check if Python is running
    if ! pgrep -f "python -m http.server 8080" > /dev/null; then
        echo "$(date): Python server is DOWN! Restarting..."
        ./server.sh
    
    # 2. Check if Cloudflared is running
    elif ! pgrep -f "cloudflared tunnel" > /dev/null; then
        echo "$(date): Cloudflared is DOWN! Restarting..."
        ./server.sh
    fi

    # Wait 60 seconds before checking again
    sleep 60
done
