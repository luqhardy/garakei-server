# Kills old processes to prevent conflicts
pkill -f cloudflared
pkill -f python

# Starts everything freshly in the background
nohup python -m http.server 8080 > /dev/null 2>&1 &
nohup cloudflared tunnel run --url http://localhost:8080 garakei > /dev/null 2>&1 &

echo "Server is ONLINE! You can now minimize Termux."
