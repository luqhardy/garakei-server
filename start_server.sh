#!/bin/bash

# Kill any existing servers to prevent duplicates
pkill -f "python -m http.server"
pkill -f cloudflared

echo "Starting Flip Phone Server..."

# 1. Start Python Server (Hidden in background)
nohup python -m http.server 8080 > python.log 2>&1 &
echo " - Python Server: ONLINE (Port 8080)"

# 2. Start Cloudflare Tunnel (Hidden in background)
# Replace 'garakei' with your actual tunnel name if different
nohup cloudflared tunnel run garakei > cloudflare.log 2>&1 &
echo " - Cloudflare Tunnel: ONLINE"

echo "Server is running in the background!"
echo "You can now close this terminal session."
